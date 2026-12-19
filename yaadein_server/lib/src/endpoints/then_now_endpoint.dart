import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/yaadein_helpers.dart';

/// Authenticated endpoint for Then & Now historic comparisons and uploading
/// user-captured "Now" photos. Never stores GPS location.
class ThenNowEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static final math.Random _random = math.Random.secure();

  /// Returns the latest Then & Now entry for [placeId], or `null` if no
  /// historic "Then" photo exists for this place.
  Future<ThenNowView?> getThenNow(Session session, int placeId) async {
    final row = await ThenNowPhoto.db.findFirstRow(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderByList: (t) => [t.createdAt.desc(), t.id.desc()],
    );
    if (row == null) return null;

    final nowUrl = await resolvePublicPhotoUrl(session, row.nowPhotoPath);
    return ThenNowView(photo: row, nowPhotoUrl: nowUrl);
  }

  /// Issues a scoped Serverpod storage upload description for a "Now" photo.
  Future<PhotoUploadInfo> createNowUploadDescription(
    Session session,
    int placeId,
    String fileExtension,
    int byteSize,
  ) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    final existing = await ThenNowPhoto.db.findFirstRow(
      session,
      where: (t) => t.placeId.equals(placeId),
    );
    if (existing == null) {
      throw MemoryValidationException(
        message: 'No historic Then photo exists for this place.',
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
        'then_now/${authUserId.uuid}/${DateTime.now().millisecondsSinceEpoch}_$nonce.$ext';

    final description = await session.storage.createUploadDescription(
      storageId: 'public',
      path: path,
    );

    return PhotoUploadInfo(uploadDescription: description, path: path);
  }

  /// Verifies that an uploaded "Now" photo belongs to the current user,
  /// exists in storage, and is within the 5 MB limit.
  Future<bool> verifyNowUpload(Session session, String path) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    final normalized = _validateScopedNowPath(path, authUserId.uuid);
    final verified = await session.storage.verifyUpload(
      storageId: 'public',
      path: normalized,
    );
    if (!verified) return false;

    final data = await session.storage.retrieveFile(
      storageId: 'public',
      path: normalized,
    );
    if (data.lengthInBytes == 0 || data.lengthInBytes > kMaxMemoryPhotoBytes) {
      await session.storage.deleteFile(storageId: 'public', path: normalized);
      return false;
    }

    return true;
  }

  /// Saves a verified "Now" photo alongside the place's historic "Then" photo.
  Future<ThenNowView> saveNowPhoto(
    Session session,
    int placeId,
    String nowPhotoPath,
    bool permissionConfirmed,
  ) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw MemoryValidationException(message: 'Authentication required.');
    }

    if (!permissionConfirmed) {
      throw MemoryValidationException(
        message: 'You must confirm permission to share this photo.',
      );
    }

    final baseThen = await ThenNowPhoto.db.findFirstRow(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.id,
    );
    if (baseThen == null) {
      throw MemoryValidationException(
        message: 'No historic Then photo exists for this place.',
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

    final validatedPath = _validateScopedNowPath(
      nowPhotoPath,
      authUserId.uuid,
    );
    final exists = await session.storage.fileExists(
      storageId: 'public',
      path: validatedPath,
    );
    if (!exists) {
      throw MemoryValidationException(
        message: 'Uploaded photo could not be verified in storage.',
      );
    }

    final inserted = await ThenNowPhoto.db.insertRow(
      session,
      ThenNowPhoto(
        placeId: placeId,
        thenImage: baseThen.thenImage,
        thenYearLabel: baseThen.thenYearLabel,
        thenAuthor: baseThen.thenAuthor,
        thenLicence: baseThen.thenLicence,
        thenSourceUrl: baseThen.thenSourceUrl,
        nowPhotoPath: validatedPath,
        nowAuthorNickname: profile.nickname,
        permissionConfirmed: true,
      ),
    );

    final nowUrl = await resolvePublicPhotoUrl(session, inserted.nowPhotoPath);
    return ThenNowView(photo: inserted, nowPhotoUrl: nowUrl);
  }

  String _validateScopedNowPath(String rawPath, String authUserUuid) {
    final cleaned = rawPath.trim();
    final expectedPrefix = 'then_now/$authUserUuid/';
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
