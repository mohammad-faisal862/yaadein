import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import 'app_theme.dart';

/// Canonical favourite tags required across Yaadein.
const List<String> kFavouriteTags = <String>[
  'historical',
  'food',
  'nature',
  'culture',
  'fun',
];

/// Radius (in meters) within which a matching place triggers a nearby prompt.
const double kNearbyPromptRadiusMeters = 150.0;

/// Maps each [MemoryCategory] to one of the 5 canonical favourite tags.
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

/// Maps one of the 5 canonical favourite tags to a [MemoryCategory].
MemoryCategory categoryForCanonicalTag(String tag) {
  switch (tag.toLowerCase()) {
    case 'historical':
      return MemoryCategory.heritage;
    case 'food':
      return MemoryCategory.streetFood;
    case 'nature':
      return MemoryCategory.nature;
    case 'culture':
      return MemoryCategory.tradition;
    case 'fun':
      return MemoryCategory.localSpot;
    default:
      return MemoryCategory.heritage;
  }
}

Color colorForTag(String tag) {
  switch (tag.toLowerCase()) {
    case 'historical':
      return YaadeinColors.tagHistorical;
    case 'food':
      return YaadeinColors.tagFood;
    case 'nature':
      return YaadeinColors.tagNature;
    case 'culture':
      return YaadeinColors.tagCulture;
    case 'fun':
      return YaadeinColors.tagFun;
    default:
      return YaadeinColors.indigo;
  }
}

IconData iconForTag(String tag) {
  switch (tag.toLowerCase()) {
    case 'historical':
      return Icons.account_balance_rounded;
    case 'food':
      return Icons.local_cafe_rounded;
    case 'nature':
      return Icons.park_rounded;
    case 'culture':
      return Icons.palette_rounded;
    case 'fun':
      return Icons.explore_rounded;
    default:
      return Icons.place_rounded;
  }
}

/// Venue anchor preset so indoor demos can jump around Hyderabad effortlessly.
class VenuePreset {
  final String id;
  final String label;
  final String subtitle;
  final double latitude;
  final double longitude;

  const VenuePreset({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.latitude,
    required this.longitude,
  });
}

const List<VenuePreset> kVenuePresets = <VenuePreset>[
  VenuePreset(
    id: 'charminar',
    label: 'Old City — Charminar',
    subtitle: 'Near Charminar, Laad Bazaar & Nimrah',
    latitude: 17.3616,
    longitude: 78.4747,
  ),
  VenuePreset(
    id: 'hussain_sagar',
    label: 'Hussain Sagar / Necklace Rd',
    subtitle: 'Central Hyderabad lakefront',
    latitude: 17.4239,
    longitude: 78.4738,
  ),
  VenuePreset(
    id: 'golconda',
    label: 'Golconda Citadel',
    subtitle: 'Western Hyderabad hill fort',
    latitude: 17.3833,
    longitude: 78.4011,
  ),
  VenuePreset(
    id: 'kbr',
    label: 'Jubilee Hills — KBR Park',
    subtitle: 'Urban green sanctuary',
    latitude: 17.4206,
    longitude: 78.4193,
  ),
];

String formatDistance(double meters) {
  if (meters <= 0) return '—';
  if (meters < 1000) return '${meters.round()} m';
  return '${(meters / 1000).toStringAsFixed(1)} km';
}
