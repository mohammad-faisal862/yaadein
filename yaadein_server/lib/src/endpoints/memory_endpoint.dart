import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/yaadein_helpers.dart';

/// Authenticated endpoint for pinning sourced memories and uploading photos.
class MemoryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static final math.Random _random = math.Random.secure();

  /// Issues a scoped Serverpod storage upload description for a memory photo.
  /// Allows only jpg, jpeg, png, or webp up to 5 MB.
  Future<PhotoUploadInfo> createPhotoUploadDescription(
    Session session,
    int placeId,
    String fileExtension,
    int byteSize,
  ) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw MemoryValidationException(
        message: 'Selected place does not exist.',
      );
    }

    final ext = fileExtension.trim().toLowerCase().replaceFirst('.', '');
    if (!kAllowedPhotoExtensions.contains(ext)) {
      throw MemoryValidationException(
        message: 'Only JPG, PNG, or WebP photos are allowed.',
      );
    }

    if (byteSize <= 0 || byteSize > kMaxMemoryPhotoBytes) {
      throw MemoryValidationException(
        message: 'Photo must be between 1 byte and 5 MB.',
      );
    }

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

  /// Verifies that an uploaded photo belongs to the current user, exists in
  /// storage, and is within the 5 MB limit.
  Future<bool> verifyPhotoUpload(Session session, String path) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    final normalized = _validateScopedPhotoPath(path, authUserId.uuid);
    final verified = await session.storage.verifyUpload(
      storageId: 'public',
      path: normalized,
    );
    if (!verified) return false;

    final data = await session.storage.retrieveFile(
      storageId: 'public',
      path: normalized,
    );
    if (data.lengthInBytes == 0 ||
        data.lengthInBytes > kMaxMemoryPhotoBytes) {
      await session.storage.deleteFile(
        storageId: 'public',
        path: normalized,
      );
      return false;
    }

    return true;
  }

  /// Pins a new sourced memory to [placeId]. All validation runs server-side
  /// and author identity is derived strictly from the authenticated session.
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
        message: 'Story must be between 10 and 2000 characters.',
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

    String? validatedPhotoPath;
    if (photoPath != null && photoPath.trim().isNotEmpty) {
      validatedPhotoPath = _validateScopedPhotoPath(
        photoPath,
        authUserId.uuid,
      );
      final exists = await session.storage.fileExists(
        storageId: 'public',
        path: validatedPhotoPath,
      );
      if (!exists) {
        throw MemoryValidationException(
          message: 'Uploaded photo could not be verified in storage.',
        );
      }
    }

    final primaryTag = primaryTagForCategory(category);
    final inserted = await Memory.db.insertRow(
      session,
      Memory(
        placeId: placeId,
        authorProfileId: profile.id,
        authorLabel: profile.nickname,
        category: category,
        originalLanguage: language,
        title: cleanedTitle,
        body: cleanedBody,
        sourceName: cleanedSource,
        permission: MemoryPermission.publicShare,
        tags: [primaryTag],
        photoPath: validatedPhotoPath,
        isSeeded: false,
      ),
    );

    final photoUrl = await resolvePublicPhotoUrl(
      session,
      inserted.photoPath,
    );

    return buildMemoryView(
      inserted,
      const [],
      language,
      photoUrl: photoUrl,
    );
  }

  String _validateScopedPhotoPath(String rawPath, String authUserUuid) {
    final cleaned = rawPath.trim();
    final expectedPrefix = 'memories/$authUserUuid/';
    if (!cleaned.startsWith(expectedPrefix) || cleaned.contains('..')) {
      throw MemoryValidationException(
        message: 'Invalid photo path for current session.',
      );
    }

    final dotIndex = cleaned.lastIndexOf('.');
    if (dotIndex == -1 || dotIndex == cleaned.length - 1) {
      throw MemoryValidationException(
        message: 'Photo path must include a valid image extension.',
      );
    }

    final ext = cleaned.substring(dotIndex + 1).toLowerCase();
    if (!kAllowedPhotoExtensions.contains(ext)) {
      throw MemoryValidationException(
        message: 'Only JPG, PNG, or WebP photos are allowed.',
      );
    }

    return cleaned;
  }
}
