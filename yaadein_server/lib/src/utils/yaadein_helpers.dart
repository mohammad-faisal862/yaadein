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

/// Allowed image extensions for memory photo uploads.
const Set<String> kAllowedPhotoExtensions = <String>{
  'jpg',
  'jpeg',
  'png',
  'webp',
};

/// Maximum memory photo upload size (5 MB).
const int kMaxMemoryPhotoBytes = 5 * 1024 * 1024;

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
    final lower = tag.trim().toLowerCase();
    if (kFavouriteTags.contains(lower)) {
      normalized.add(lower);
    }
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
}) {
  final primaryTag = primaryTagForCategory(memory.category);
  if (memory.originalLanguage == requestedLanguage) {
    return MemoryView(
      memory: memory,
      displayTitle: memory.title,
      displayBody: memory.body,
      displayLanguage: memory.originalLanguage,
      isTranslated: false,
      primaryTag: primaryTag,
      photoUrl: photoUrl,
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
      photoUrl: photoUrl,
    );
  }

  return MemoryView(
    memory: memory,
    displayTitle: memory.title,
    displayBody: memory.body,
    displayLanguage: memory.originalLanguage,
    isTranslated: false,
    primaryTag: primaryTag,
    photoUrl: photoUrl,
  );
}
