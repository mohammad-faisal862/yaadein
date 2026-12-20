import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/yaadein_helpers.dart';

/// Authenticated endpoint for pinning sourced memories with optional photo,
/// audio, or video attachments.
class MemoryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static final math.Random _random = math.Random.secure();

  /// Issues a scoped Serverpod storage upload description for a memory
  /// attachment ([photo], [audio], or [video]), enforcing format, size, and
  /// duration limits server-side.
  Future<PhotoUploadInfo> createMediaUploadDescription(
    Session session,
    int placeId,
    MemoryMediaType mediaType,
    String fileExtension,
    int byteSize, {
    int? durationSeconds,
  }) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    if (mediaType == MemoryMediaType.text) {
      throw MemoryValidationException(
        message: 'Media type must be photo, audio, or video.',
      );
    }

    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw MemoryValidationException(
        message: 'Selected place does not exist.',
      );
    }

    final ext = fileExtension.trim().toLowerCase().replaceFirst('.', '');
    final allowed = allowedExtensionsForMediaType(mediaType);
    if (!allowed.contains(ext)) {
      throw MemoryValidationException(
        message:
            'Unsupported ${mediaType.name} format ".$ext". Allowed: ${allowed.join(', ')}.',
      );
    }

    final maxBytes = maxBytesForMediaType(mediaType);
    if (byteSize <= 0 || byteSize > maxBytes) {
      final maxMb = (maxBytes / (1024 * 1024)).round();
      throw MemoryValidationException(
        message:
            '${_capitalize(mediaType.name)} file is too large (max $maxMb MB).',
      );
    }

    _validateDuration(mediaType, durationSeconds);

    final nonce = List.generate(
      8,
      (_) => _random.nextInt(16).toRadixString(16),
    ).join();
    final path =
        'memories/${authUserId.uuid}/${DateTime.now().millisecondsSinceEpoch}_$nonce.$ext';

    final description = await session.storage.createUploadDescription(
      storageId: 'public',
      path: path,
    );

    return PhotoUploadInfo(uploadDescription: description, path: path);
  }

  /// Verifies that an uploaded attachment belongs to the current user,
  /// exists in storage, and matches the type's size limit.
  Future<bool> verifyMediaUpload(
    Session session,
    MemoryMediaType mediaType,
    String path,
  ) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    if (mediaType == MemoryMediaType.text) {
      return false;
    }

    final normalized = _validateScopedMediaPath(
      path,
      authUserId.uuid,
      mediaType,
    );
    final verified = await session.storage.verifyUpload(
      storageId: 'public',
      path: normalized,
    );
    if (!verified) return false;

    final data = await session.storage.retrieveFile(
      storageId: 'public',
      path: normalized,
    );
    final maxBytes = maxBytesForMediaType(mediaType);
    if (data.lengthInBytes == 0 || data.lengthInBytes > maxBytes) {
      await session.storage.deleteFile(
        storageId: 'public',
        path: normalized,
      );
      return false;
    }

    return true;
  }

  /// Backward-compatible helper for photo-only callers.
  Future<PhotoUploadInfo> createPhotoUploadDescription(
    Session session,
    int placeId,
    String fileExtension,
    int byteSize,
  ) {
    return createMediaUploadDescription(
      session,
      placeId,
      MemoryMediaType.photo,
      fileExtension,
      byteSize,
    );
  }

  /// Backward-compatible helper for photo-only verification.
  Future<bool> verifyPhotoUpload(Session session, String path) {
    return verifyMediaUpload(session, MemoryMediaType.photo, path);
  }

  /// Pins a new sourced memory to [placeId]. Requires a written summary ([body]),
  /// a [source], 1–3 valid [hashtags], and [permissionConfirmed == true].
  /// Author is derived strictly from the authenticated session.
  Future<MemoryView> pinMemory(
    Session session,
    int placeId,
    MemoryCategory category,
    AppLanguage language,
    String title,
    String body,
    String source,
    bool permissionConfirmed, {
    String? photoPath,
    MemoryMediaType mediaType = MemoryMediaType.text,
    String? mediaPath,
    int? mediaDurationSeconds,
    List<String> hashtags = const [],
  }) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    if (!permissionConfirmed) {
      throw MemoryValidationException(
        message: 'You must confirm permission to share this memory.',
      );
    }

    final cleanedSource = source.trim();
    if (cleanedSource.isEmpty) {
      throw MemoryValidationException(
        message: 'A source is required so every memory stays verifiable.',
      );
    }
    if (cleanedSource.length < 2 || cleanedSource.length > 200) {
      throw MemoryValidationException(
        message: 'Source must be between 2 and 200 characters.',
      );
    }

    final cleanedTitle = title.trim();
    if (cleanedTitle.length < 3 || cleanedTitle.length > 120) {
      throw MemoryValidationException(
        message: 'Title must be between 3 and 120 characters.',
      );
    }

    final cleanedBody = body.trim();
    if (cleanedBody.length < 10 || cleanedBody.length > 2000) {
      throw MemoryValidationException(
        message:
            'Written summary/story is required (10–2000 characters) so visitors and Q&A can use it.',
      );
    }

    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw MemoryValidationException(
        message: 'Selected place does not exist.',
      );
    }

    final profile = await GuestProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw MemoryValidationException(
        message: 'Guest profile not found for this session.',
      );
    }

    final rawAttachmentPath = (mediaPath != null && mediaPath.trim().isNotEmpty)
        ? mediaPath.trim()
        : (photoPath != null && photoPath.trim().isNotEmpty)
        ? photoPath.trim()
        : null;

    var effectiveMediaType = MemoryMediaType.text;
    String? validatedMediaPath;
    if (rawAttachmentPath != null) {
      effectiveMediaType = mediaType == MemoryMediaType.text
          ? MemoryMediaType.photo
          : mediaType;

      _validateDuration(effectiveMediaType, mediaDurationSeconds);

      validatedMediaPath = _validateScopedMediaPath(
        rawAttachmentPath,
        authUserId.uuid,
        effectiveMediaType,
      );
      final exists = await session.storage.fileExists(
        storageId: 'public',
        path: validatedMediaPath,
      );
      if (!exists) {
        throw MemoryValidationException(
          message: 'Uploaded attachment could not be verified in storage.',
        );
      }

      final stored = await session.storage.retrieveFile(
        storageId: 'public',
        path: validatedMediaPath,
      );
      final maxBytes = maxBytesForMediaType(effectiveMediaType);
      if (stored.lengthInBytes == 0 || stored.lengthInBytes > maxBytes) {
        await session.storage.deleteFile(
          storageId: 'public',
          path: validatedMediaPath,
        );
        final maxMb = (maxBytes / (1024 * 1024)).round();
        throw MemoryValidationException(
          message:
              '${_capitalize(effectiveMediaType.name)} attachment exceeds the $maxMb MB limit.',
        );
      }
    }

    final normalizedHashtags = validateAndNormalizeHashtags(hashtags);
    if (normalizedHashtags == null) {
      throw MemoryValidationException(
        message:
            'Hashtags must be chosen from: ${kMemoryHashtags.join(', ')}.',
      );
    }
    if (normalizedHashtags.isEmpty || normalizedHashtags.length > 3) {
      throw MemoryValidationException(
        message: 'Please select between 1 and 3 hashtags for this memory.',
      );
    }

    // Detect language authoritatively from title + body script, ignoring
    // whatever language value the client passed.
    final detectedLanguage = detectLanguageFromScript(
      '$cleanedTitle $cleanedBody',
    );
    final primaryTag = primaryTagForCategory(category);
    final inserted = await Memory.db.insertRow(
      session,
      Memory(
        placeId: placeId,
        authorProfileId: profile.id,
        authorLabel: profile.nickname,
        category: category,
        originalLanguage: detectedLanguage,
        title: cleanedTitle,
        body: cleanedBody,
        sourceName: cleanedSource,
        permission: MemoryPermission.publicShare,
        tags: [primaryTag],
        hashtags: normalizedHashtags,
        photoPath: effectiveMediaType == MemoryMediaType.photo
            ? validatedMediaPath
            : null,
        mediaType: effectiveMediaType,
        mediaPath: validatedMediaPath,
        isSeeded: false,
      ),
    );

    final mediaUrl = await resolvePublicPhotoUrl(
      session,
      inserted.mediaPath ?? inserted.photoPath,
    );

    return buildMemoryView(
      inserted,
      const [],
      detectedLanguage,
      photoUrl: effectiveMediaType == MemoryMediaType.photo ? mediaUrl : null,
      mediaUrl: mediaUrl,
    );
  }

  /// Returns sourced, permitted memories from places within [radiusMeters]
  /// of ([latitude], [longitude]), sorted nearest-first and optionally
  /// filtered by [hashtags]. Never stores the caller's coordinates.
  Future<List<NearbyMemoryItem>> getNearbyMemories(
    Session session,
    double latitude,
    double longitude,
    double radiusMeters, {
    List<String> hashtags = const [],
    int limit = 20,
    int offset = 0,
  }) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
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

    final normalizedHashtags = validateAndNormalizeHashtags(hashtags);
    if (normalizedHashtags == null) {
      throw MemoryValidationException(
        message:
            'Hashtags must be chosen from: ${kMemoryHashtags.join(', ')}.',
      );
    }

    final profile = await GuestProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final preferredLang = profile?.preferredLanguage ?? AppLanguage.en;

    final clampedRadius = radiusMeters.clamp(50.0, 25000.0);
    final clampedLimit = limit.clamp(1, 50);
    final clampedOffset = offset < 0 ? 0 : offset;

    final allPlaces = await Place.db.find(session);
    final nearbyPlacesById = <int, ({Place place, double distance})>{};
    for (final p in allPlaces) {
      final pid = p.id;
      if (pid == null) continue;
      final dist = distanceMetersBetween(
        latitude,
        longitude,
        p.latitude,
        p.longitude,
      );
      if (dist <= clampedRadius) {
        nearbyPlacesById[pid] = (place: p, distance: dist);
      }
    }

    if (nearbyPlacesById.isEmpty) return const [];

    final memories = await Memory.db.find(
      session,
      where: (t) =>
          t.placeId.inSet(nearbyPlacesById.keys.toSet()) &
          t.permission.notEquals(MemoryPermission.privateDraft),
      orderBy: (t) => t.createdAt.desc(),
    );

    final filterSet = normalizedHashtags.toSet();
    final eligible = memories.where((m) {
      if (m.sourceName.trim().isEmpty) return false;
      if (filterSet.isEmpty) return true;
      final memTags = (m.hashtags ?? const <String>[])
          .map((e) => e.toLowerCase())
          .toSet();
      return memTags.intersection(filterSet).isNotEmpty;
    }).toList();

    if (eligible.isEmpty) return const [];

    eligible.sort((a, b) {
      final da = nearbyPlacesById[a.placeId]!.distance;
      final db = nearbyPlacesById[b.placeId]!.distance;
      final cmp = da.compareTo(db);
      if (cmp != 0) return cmp;
      return b.createdAt.compareTo(a.createdAt);
    });

    final paged = eligible.skip(clampedOffset).take(clampedLimit).toList();
    if (paged.isEmpty) return const [];

    final memoryIds = paged.map((m) => m.id).nonNulls.toSet();
    final translations = memoryIds.isEmpty
        ? <MemoryTranslation>[]
        : await MemoryTranslation.db.find(
            session,
            where: (t) => t.memoryId.inSet(memoryIds),
          );
    final translationsById = <int, List<MemoryTranslation>>{};
    for (final tr in translations) {
      translationsById.putIfAbsent(tr.memoryId, () => []).add(tr);
    }

    final items = <NearbyMemoryItem>[];
    for (final m in paged) {
      final placeEntry = nearbyPlacesById[m.placeId]!;
      final mediaUrl = await resolvePublicPhotoUrl(
        session,
        m.mediaPath ?? m.photoPath,
      );
      final view = buildMemoryView(
        m,
        translationsById[m.id] ?? const [],
        preferredLang,
        photoUrl: m.photoPath != null ? mediaUrl : null,
        mediaUrl: mediaUrl,
      );
      items.add(
        NearbyMemoryItem(
          memoryView: view,
          place: placeEntry.place,
          distanceMeters: placeEntry.distance,
        ),
      );
    }

    return items;
  }

  void _validateDuration(MemoryMediaType type, int? durationSeconds) {
    if (durationSeconds == null) return;
    final maxSeconds = maxDurationSecondsForMediaType(type);
    if (maxSeconds == null) return;
    if (durationSeconds <= 0 || durationSeconds > maxSeconds) {
      throw MemoryValidationException(
        message:
            '${_capitalize(type.name)} duration must be between 1 and $maxSeconds seconds.',
      );
    }
  }

  String _validateScopedMediaPath(
    String rawPath,
    String authUserUuid,
    MemoryMediaType mediaType,
  ) {
    final cleaned = rawPath.trim();
    final expectedPrefix = 'memories/$authUserUuid/';
    if (!cleaned.startsWith(expectedPrefix) || cleaned.contains('..')) {
      throw MemoryValidationException(
        message: 'Invalid media path for current session.',
      );
    }

    final dotIndex = cleaned.lastIndexOf('.');
    if (dotIndex == -1 || dotIndex == cleaned.length - 1) {
      throw MemoryValidationException(
        message: 'Media path must include a valid file extension.',
      );
    }

    final ext = cleaned.substring(dotIndex + 1).toLowerCase();
    final allowed = allowedExtensionsForMediaType(mediaType);
    if (!allowed.contains(ext)) {
      throw MemoryValidationException(
        message:
            'Unsupported ${mediaType.name} format ".$ext". Allowed: ${allowed.join(', ')}.',
      );
    }

    return cleaned;
  }

  String _capitalize(String value) =>
      value.isEmpty ? value : value[0].toUpperCase() + value.substring(1);
}
