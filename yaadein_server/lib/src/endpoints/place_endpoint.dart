import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/yaadein_helpers.dart';

/// Authenticated read, search, and creation endpoints for places.
class PlaceEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const int _maxNewPlacesPerDay = 10;
  static const double _duplicateRadiusMeters = 30.0;
  static final math.Random _random = math.Random.secure();

  /// Searches places by name across EN, HI, and TE (returns at most 5 matches).
  Future<List<Place>> searchPlaces(Session session, String query) async {
    final cleaned = query.trim();
    if (cleaned.length < 2) return const [];

    final pattern = '%$cleaned%';
    return Place.db.find(
      session,
      where: (t) =>
          t.nameEn.ilike(pattern) |
          t.nameHi.ilike(pattern) |
          t.nameTe.ilike(pattern),
      orderBy: (t) => t.id,
      limit: 5,
    );
  }

  /// Creates a new community place after validating coordinates, name length,
  /// canonical tag, per-user daily rate limit, and 30 m duplicate check.
  Future<Place> createPlace(
    Session session,
    String name,
    String primaryTag,
    double latitude,
    double longitude, {
    String? areaLabel,
  }) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    final profile = await GuestProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null || profile.id == null) {
      throw MemoryValidationException(
        message: 'Guest profile not found for this session.',
      );
    }

    final cleanedName = name.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (cleanedName.length < 3 || cleanedName.length > 80) {
      throw MemoryValidationException(
        message: 'Place name must be between 3 and 80 characters.',
      );
    }

    final normalizedTag = primaryTag.trim().toLowerCase();
    if (!kFavouriteTags.contains(normalizedTag)) {
      throw MemoryValidationException(
        message:
            'Tag must be one of: historical, food, nature, culture, fun.',
      );
    }

    if (latitude.isNaN ||
        latitude.isInfinite ||
        longitude.isNaN ||
        longitude.isInfinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw MemoryValidationException(
        message: 'Valid latitude and longitude coordinates are required.',
      );
    }

    // Per-user daily rate limit.
    final since = DateTime.now().toUtc().subtract(const Duration(hours: 24));
    final createdToday = await Place.db.count(
      session,
      where: (t) =>
          t.createdByProfileId.equals(profile.id!) & (t.createdAt > since),
    );
    if (createdToday >= _maxNewPlacesPerDay) {
      throw MemoryValidationException(
        message:
            'Daily limit reached: you can create up to $_maxNewPlacesPerDay new places per day.',
      );
    }

    // Duplicate check: same name (case-insensitive) within 30 m.
    final allPlaces = await Place.db.find(session);
    final lowerName = cleanedName.toLowerCase();
    for (final existing in allPlaces) {
      final sameName =
          existing.nameEn.trim().toLowerCase() == lowerName ||
          existing.nameHi.trim().toLowerCase() == lowerName ||
          existing.nameTe.trim().toLowerCase() == lowerName;
      if (!sameName) continue;

      final dist = distanceMetersBetween(
        latitude,
        longitude,
        existing.latitude,
        existing.longitude,
      );
      if (dist <= _duplicateRadiusMeters) {
        throw MemoryValidationException(
          message:
              'A place named "$cleanedName" already exists within 30 m. Select it instead.',
        );
      }
    }

    final slugBase = cleanedName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    final nonce = List.generate(
      6,
      (_) => _random.nextInt(16).toRadixString(16),
    ).join();
    final slug =
        '${slugBase.isEmpty ? 'place' : slugBase}-${DateTime.now().millisecondsSinceEpoch}-$nonce';

    final cleanedArea = areaLabel?.trim();
    return Place.db.insertRow(
      session,
      Place(
        slug: slug,
        nameEn: cleanedName,
        nameHi: cleanedName,
        nameTe: cleanedName,
        shortDescEn: 'Community-pinned place added by ${profile.nickname}.',
        shortDescHi: '${profile.nickname} द्वारा जोड़ा गया स्थान।',
        shortDescTe: '${profile.nickname} జోడించిన ప్రదేశం.',
        areaLabel: (cleanedArea != null && cleanedArea.isNotEmpty)
            ? cleanedArea
            : 'Community Spot',
        latitude: latitude,
        longitude: longitude,
        tags: [normalizedTag],
        isDemoImage: false,
        isSeeded: false,
        createdByProfileId: profile.id,
      ),
    );
  }

  /// Lists all places sorted by distance from the viewer (when coordinates are
  /// provided), optionally filtered by a canonical tag (`historical`, `food`,
  /// `nature`, `culture`, `fun`).
  Future<List<PlaceSummary>> listPlaces(
    Session session, {
    double? latitude,
    double? longitude,
    String? tagFilter,
  }) async {
    final authUserId = session.authenticated?.authUserId;
    GuestProfile? profile;
    if (authUserId != null) {
      profile = await GuestProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
    }

    final normalizedFilter = tagFilter?.trim().toLowerCase();
    final filterActive = normalizedFilter != null &&
        normalizedFilter.isNotEmpty &&
        kFavouriteTags.contains(normalizedFilter);

    final places = await Place.db.find(
      session,
      orderBy: (t) => t.id,
    );

    final allPublicMemories = await Memory.db.find(
      session,
      where: (t) => t.permission.notEquals(MemoryPermission.privateDraft),
    );
    final countsByPlaceId = <int, int>{};
    for (final m in allPublicMemories) {
      if (m.sourceName.trim().isEmpty) continue;
      countsByPlaceId[m.placeId] = (countsByPlaceId[m.placeId] ?? 0) + 1;
    }

    final favTags = profile?.favouriteTags.toSet() ?? const <String>{};
    final items = <PlaceSummary>[];

    for (final place in places) {
      if (filterActive && !place.tags.contains(normalizedFilter)) {
        continue;
      }

      final distance = (latitude != null && longitude != null)
          ? distanceMetersBetween(
              latitude,
              longitude,
              place.latitude,
              place.longitude,
            )
          : 0.0;

      final matched = place.tags.where(favTags.contains).toList();
      items.add(
        PlaceSummary(
          place: place,
          distanceMeters: distance,
          memoryCount: countsByPlaceId[place.id] ?? 0,
          matchedTags: matched,
        ),
      );
    }

    if (latitude != null && longitude != null) {
      items.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
    }

    return items;
  }

  /// Returns a single place with its sourced, permitted memories rendered in
  /// [language] (or original language when no stored translation exists).
  Future<PlaceDetail?> getPlaceDetail(
    Session session,
    int placeId,
    AppLanguage language,
  ) async {
    final place = await Place.db.findById(session, placeId);
    if (place == null) return null;

    final authUserId = session.authenticated?.authUserId;
    int? currentProfileId;
    if (authUserId != null) {
      final profile = await GuestProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      currentProfileId = profile?.id;
    }

    final memories = await Memory.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.createdAt.desc(),
    );

    final visibleMemories = memories.where((m) {
      if (m.permission == MemoryPermission.privateDraft) {
        return currentProfileId != null && m.authorProfileId == currentProfileId;
      }
      return true;
    }).toList();

    final memoryIds = visibleMemories.map((m) => m.id).nonNulls.toSet();
    final translations = memoryIds.isEmpty
        ? <MemoryTranslation>[]
        : await MemoryTranslation.db.find(
            session,
            where: (t) => t.memoryId.inSet(memoryIds),
          );

    final translationsByMemoryId = <int, List<MemoryTranslation>>{};
    for (final tr in translations) {
      translationsByMemoryId.putIfAbsent(tr.memoryId, () => []).add(tr);
    }

    final views = <MemoryView>[];
    for (final m in visibleMemories) {
      final attachmentPath = m.mediaPath ?? m.photoPath;
      final mediaUrl = await resolvePublicPhotoUrl(session, attachmentPath);
      views.add(
        buildMemoryView(
          m,
          translationsByMemoryId[m.id] ?? const [],
          language,
          photoUrl: m.photoPath != null ? mediaUrl : null,
          mediaUrl: mediaUrl,
        ),
      );
    }

    return PlaceDetail(
      place: place,
      memories: views,
      memoryCount: views.length,
    );
  }
}
