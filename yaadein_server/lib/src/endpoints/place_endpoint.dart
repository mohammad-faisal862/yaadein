import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/yaadein_helpers.dart';

/// Authenticated read endpoints for places, map pins, and sourced memories.
class PlaceEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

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
      final photoUrl = await resolvePublicPhotoUrl(session, m.photoPath);
      views.add(
        buildMemoryView(
          m,
          translationsByMemoryId[m.id] ?? const [],
          language,
          photoUrl: photoUrl,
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
