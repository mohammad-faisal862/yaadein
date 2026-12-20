import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Canonical favourite tags allowed across Yaadein.
const List<String> kFavouriteTags = <String>[
  'historical',
  'food',
  'nature',
  'culture',
  'fun',
];

/// Fixed list of 11 memory & interest hashtags.
const List<String> kMemoryHashtags = <String>[
  'food',
  'mystery',
  'horror',
  'enjoy',
  'cricket',
  'sports',
  'study',
  'movie',
  'songs',
  'dance',
  'college',
];

/// Allowed image extensions for memory photo uploads.
const Set<String> kAllowedPhotoExtensions = <String>{
  'jpg',
  'jpeg',
  'png',
  'webp',
};

/// Allowed audio extensions for memory audio uploads.
const Set<String> kAllowedAudioExtensions = <String>{
  'm4a',
  'mp3',
  'aac',
  'wav',
  'ogg',
};

/// Allowed video extensions for memory video uploads.
const Set<String> kAllowedVideoExtensions = <String>{
  'mp4',
  'webm',
  'mov',
};

/// Maximum memory photo upload size (5 MB).
const int kMaxMemoryPhotoBytes = 5 * 1024 * 1024;

/// Maximum memory audio upload size (10 MB) and duration (180 seconds).
const int kMaxMemoryAudioBytes = 10 * 1024 * 1024;
const int kMaxMemoryAudioSeconds = 180;

/// Maximum memory video upload size (30 MB) and duration (60 seconds).
const int kMaxMemoryVideoBytes = 30 * 1024 * 1024;
const int kMaxMemoryVideoSeconds = 60;

Set<String> allowedExtensionsForMediaType(MemoryMediaType type) {
  switch (type) {
    case MemoryMediaType.photo:
      return kAllowedPhotoExtensions;
    case MemoryMediaType.audio:
      return kAllowedAudioExtensions;
    case MemoryMediaType.video:
      return kAllowedVideoExtensions;
    case MemoryMediaType.text:
      return const <String>{};
  }
}

int maxBytesForMediaType(MemoryMediaType type) {
  switch (type) {
    case MemoryMediaType.photo:
      return kMaxMemoryPhotoBytes;
    case MemoryMediaType.audio:
      return kMaxMemoryAudioBytes;
    case MemoryMediaType.video:
      return kMaxMemoryVideoBytes;
    case MemoryMediaType.text:
      return 0;
  }
}

int? maxDurationSecondsForMediaType(MemoryMediaType type) {
  switch (type) {
    case MemoryMediaType.audio:
      return kMaxMemoryAudioSeconds;
    case MemoryMediaType.video:
      return kMaxMemoryVideoSeconds;
    case MemoryMediaType.photo:
    case MemoryMediaType.text:
      return null;
  }
}

/// Maps every [MemoryCategory] to one of the 5 canonical favourite tags.
String primaryTagForCategory(MemoryCategory category) {
  switch (category) {
    case MemoryCategory.heritage:
    case MemoryCategory.architecture:
      return 'historical';
    case MemoryCategory.streetFood:
      return 'food';
    case MemoryCategory.nature:
      return 'nature';
    case MemoryCategory.tradition:
    case MemoryCategory.artsCraft:
      return 'culture';
    case MemoryCategory.localSpot:
      return 'fun';
  }
}

/// Filters incoming tags to the canonical allowlist without duplicates.
List<String> normalizeFavouriteTags(Iterable<String> rawTags) {
  final normalized = <String>{};
  for (final tag in rawTags) {
    final lower = tag.trim().toLowerCase().replaceFirst('#', '');
    if (kFavouriteTags.contains(lower) || kMemoryHashtags.contains(lower)) {
      normalized.add(lower);
    }
  }
  return normalized.toList();
}

/// Normalizes hashtags against [kMemoryHashtags], returning `null` if any
/// provided value is not in the fixed allowlist.
List<String>? validateAndNormalizeHashtags(Iterable<String> rawHashtags) {
  final normalized = <String>{};
  for (final tag in rawHashtags) {
    final lower = tag.trim().toLowerCase().replaceFirst('#', '');
    if (lower.isEmpty) continue;
    if (!kMemoryHashtags.contains(lower)) {
      return null;
    }
    normalized.add(lower);
  }
  return normalized.toList();
}

/// Haversine distance between two WGS-84 coordinates, in meters.
double distanceMetersBetween(
  double lat1,
  double lng1,
  double lat2,
  double lng2,
) {
  const earthRadiusMeters = 6371000.0;
  final dLat = _toRadians(lat2 - lat1);
  final dLng = _toRadians(lng2 - lng1);
  final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(_toRadians(lat1)) *
          math.cos(_toRadians(lat2)) *
          math.sin(dLng / 2) *
          math.sin(dLng / 2);
  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  return earthRadiusMeters * c;
}

double _toRadians(double degrees) => degrees * math.pi / 180.0;

/// Detects language (`en`, `hi`, `te`) by counting Unicode script letters:
/// Devanagari (U+0900–U+097F), Telugu (U+0C00–U+0C7F), and Latin.
///
/// Known limit: Hindi or Telugu written in English/Latin letters (e.g.
/// Hinglish) is detected as English (`AppLanguage.en`). Defaults to `en` when
/// no letters are present.
AppLanguage detectLanguageFromScript(String text) {
  var devanagariCount = 0;
  var teluguCount = 0;
  var latinCount = 0;

  for (final rune in text.runes) {
    if (rune >= 0x0900 && rune <= 0x097F) {
      devanagariCount++;
    } else if (rune >= 0x0C00 && rune <= 0x0C7F) {
      teluguCount++;
    } else if ((rune >= 0x0041 && rune <= 0x005A) ||
        (rune >= 0x0061 && rune <= 0x007A) ||
        (rune >= 0x00C0 && rune <= 0x024F)) {
      latinCount++;
    }
  }

  if (devanagariCount == 0 && teluguCount == 0 && latinCount == 0) {
    return AppLanguage.en;
  }

  if (devanagariCount > teluguCount && devanagariCount > latinCount) {
    return AppLanguage.hi;
  }
  if (teluguCount > devanagariCount && teluguCount > latinCount) {
    return AppLanguage.te;
  }
  return AppLanguage.en;
}

/// Resolves a public download URL for a stored photo path, if present.
Future<String?> resolvePublicPhotoUrl(
  Session session,
  String? photoPath,
) async {
  if (photoPath == null || photoPath.trim().isEmpty) return null;
  try {
    final uri = await session.storage.publicDownloadUrl(
      storageId: 'public',
      path: photoPath,
    );
    return uri.toString();
  } catch (_) {
    return null;
  }
}

/// Builds a [MemoryView] using the viewer's language when a stored translation
/// exists, otherwise falling back strictly to the original text and language.
MemoryView buildMemoryView(
  Memory memory,
  List<MemoryTranslation> translations,
  AppLanguage requestedLanguage, {
  String? photoUrl,
  String? mediaUrl,
}) {
  final primaryTag = primaryTagForCategory(memory.category);
  final effectiveMediaType =
      (memory.mediaType == MemoryMediaType.text &&
          memory.photoPath != null &&
          memory.photoPath!.isNotEmpty)
      ? MemoryMediaType.photo
      : memory.mediaType;
  final effectiveMediaUrl = mediaUrl ?? photoUrl;

  if (memory.originalLanguage == requestedLanguage) {
    return MemoryView(
      memory: memory,
      displayTitle: memory.title,
      displayBody: memory.body,
      displayLanguage: memory.originalLanguage,
      isTranslated: false,
      primaryTag: primaryTag,
      photoUrl: photoUrl ?? effectiveMediaUrl,
      mediaType: effectiveMediaType,
      mediaUrl: effectiveMediaUrl,
    );
  }

  MemoryTranslation? match;
  for (final t in translations) {
    if (t.language == requestedLanguage) {
      match = t;
      break;
    }
  }

  if (match != null) {
    return MemoryView(
      memory: memory,
      displayTitle: match.title,
      displayBody: match.body,
      displayLanguage: match.language,
      isTranslated: true,
      primaryTag: primaryTag,
      photoUrl: photoUrl ?? effectiveMediaUrl,
      mediaType: effectiveMediaType,
      mediaUrl: effectiveMediaUrl,
    );
  }

  return MemoryView(
    memory: memory,
    displayTitle: memory.title,
    displayBody: memory.body,
    displayLanguage: memory.originalLanguage,
    isTranslated: false,
    primaryTag: primaryTag,
    photoUrl: photoUrl ?? effectiveMediaUrl,
    mediaType: effectiveMediaType,
    mediaUrl: effectiveMediaUrl,
  );
}
