import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../client.dart';
import '../core/app_constants.dart';

enum PlacesViewMode { list, map }

class NearbyPromptMatch {
  final Place place;
  final double distanceMeters;
  final String matchedTag;

  const NearbyPromptMatch({
    required this.place,
    required this.distanceMeters,
    required this.matchedTag,
  });
}

/// Manages the Hyderabad place list, map pins, client-side distance sorting,
/// tag filter, active place detail state, and pinning new sourced memories.
class PlacesProvider extends ChangeNotifier {
  PlacesViewMode _viewMode = PlacesViewMode.list;
  String? _selectedTag;

  List<PlaceSummary> _places = const [];
  bool _isLoadingPlaces = false;
  String? _placesError;

  PlaceDetail? _activeDetail;
  bool _isLoadingDetail = false;
  String? _detailError;

  PlacesViewMode get viewMode => _viewMode;
  String? get selectedTag => _selectedTag;
  List<PlaceSummary> get places => _places;
  bool get isLoadingPlaces => _isLoadingPlaces;
  String? get placesError => _placesError;

  PlaceDetail? get activeDetail => _activeDetail;
  bool get isLoadingDetail => _isLoadingDetail;
  String? get detailError => _detailError;

  void setViewMode(PlacesViewMode mode) {
    if (_viewMode == mode) return;
    _viewMode = mode;
    notifyListeners();
  }

  Future<void> setTagFilter(
    String? tag, {
    required double userLatitude,
    required double userLongitude,
    required List<String> favouriteTags,
  }) async {
    if (_selectedTag == tag) return;
    _selectedTag = tag;
    notifyListeners();
    await loadPlaces(
      userLatitude: userLatitude,
      userLongitude: userLongitude,
      favouriteTags: favouriteTags,
    );
  }

  /// Fetches places from the server without storing user location, then sorts
  /// nearest-first locally using [Geolocator.distanceBetween].
  Future<void> loadPlaces({
    required double userLatitude,
    required double userLongitude,
    List<String> favouriteTags = const [],
  }) async {
    _isLoadingPlaces = true;
    _placesError = null;
    notifyListeners();

    try {
      final result = await client.place.listPlaces(
        tagFilter: _selectedTag,
      );
      _places = _sortSummariesByDistance(
        result,
        userLatitude: userLatitude,
        userLongitude: userLongitude,
        favouriteTags: favouriteTags,
      );
    } catch (e) {
      debugPrint('loadPlaces failed: $e');
      _placesError = 'Unable to load places from the server right now.';
    } finally {
      _isLoadingPlaces = false;
      notifyListeners();
    }
  }

  /// Recalculates client-side distances & matched tags whenever GPS or
  /// simulated walking moves, keeping nearest-first order at 60fps.
  void recalculateDistances({
    required double userLatitude,
    required double userLongitude,
    required List<String> favouriteTags,
  }) {
    if (_places.isEmpty) return;
    _places = _sortSummariesByDistance(
      _places,
      userLatitude: userLatitude,
      userLongitude: userLongitude,
      favouriteTags: favouriteTags,
    );
    notifyListeners();
  }

  List<PlaceSummary> _sortSummariesByDistance(
    List<PlaceSummary> source, {
    required double userLatitude,
    required double userLongitude,
    required List<String> favouriteTags,
  }) {
    final favSet = favouriteTags.map((e) => e.toLowerCase()).toSet();
    final updated = source.map((item) {
      final distance = Geolocator.distanceBetween(
        userLatitude,
        userLongitude,
        item.place.latitude,
        item.place.longitude,
      );
      final matched = item.place.tags
          .where((t) => favSet.contains(t.toLowerCase()))
          .toList();
      return item.copyWith(
        distanceMeters: distance,
        matchedTags: matched,
      );
    }).toList();

    updated.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
    return updated;
  }

  /// Returns the nearest place within [kNearbyPromptRadiusMeters] (150 m)
  /// that matches any of the user's [favouriteTags], or `null` if none match.
  NearbyPromptMatch? findNearbyPrompt(List<String> favouriteTags) {
    if (favouriteTags.isEmpty || _places.isEmpty) return null;
    final favSet = favouriteTags.map((e) => e.toLowerCase()).toSet();

    for (final item in _places) {
      if (item.distanceMeters > kNearbyPromptRadiusMeters) {
        // List is sorted nearest-first; once beyond radius we can stop.
        break;
      }
      final matchedTag = item.place.tags.cast<String?>().firstWhere(
        (t) => t != null && favSet.contains(t.toLowerCase()),
        orElse: () => null,
      );
      if (matchedTag != null) {
        return NearbyPromptMatch(
          place: item.place,
          distanceMeters: item.distanceMeters,
          matchedTag: matchedTag,
        );
      }
    }
    return null;
  }

  Future<void> loadPlaceDetail(int placeId, AppLanguage language) async {
    _isLoadingDetail = true;
    _detailError = null;
    notifyListeners();

    try {
      final detail = await client.place.getPlaceDetail(placeId, language);
      if (detail == null) {
        _detailError = 'This place could not be found.';
        _activeDetail = null;
      } else {
        _activeDetail = detail;
      }
    } catch (e) {
      debugPrint('loadPlaceDetail failed: $e');
      _detailError = 'Could not load stories for this place.';
    } finally {
      _isLoadingDetail = false;
      notifyListeners();
    }
  }

  /// Creates a new community place on the server before attaching a memory.
  Future<Place> createPlace({
    required String name,
    required String primaryTag,
    required double latitude,
    required double longitude,
  }) {
    return client.place.createPlace(
      name,
      primaryTag,
      latitude,
      longitude,
    );
  }

  /// Uploads an optional photo, audio, or video attachment via Serverpod file
  /// storage and returns its verified server-scoped storage path.
  Future<String> uploadMemoryMedia({
    required int placeId,
    required MemoryMediaType mediaType,
    required String fileExtension,
    required Uint8List bytes,
    int? durationSeconds,
  }) async {
    final info = await client.memory.createMediaUploadDescription(
      placeId,
      mediaType,
      fileExtension,
      bytes.lengthInBytes,
      durationSeconds: durationSeconds,
    );

    final uploader = FileUploader(info.uploadDescription);
    final uploaded = await uploader.uploadByteData(ByteData.sublistView(bytes));
    if (!uploaded) {
      throw MemoryValidationException(
        message: 'Media upload failed before reaching storage.',
      );
    }

    final verified = await client.memory.verifyMediaUpload(
      mediaType,
      info.path,
    );
    if (!verified) {
      throw MemoryValidationException(
        message: 'Uploaded attachment failed verification (check format/size).',
      );
    }

    return info.path;
  }

  /// Pins a sourced memory on the server and refreshes the active place detail
  /// and place list counts immediately.
  Future<MemoryView> pinMemory({
    required int placeId,
    required MemoryCategory category,
    required AppLanguage language,
    required String title,
    required String body,
    required String source,
    required bool permissionConfirmed,
    required AppLanguage viewerLanguage,
    required double userLatitude,
    required double userLongitude,
    List<String> favouriteTags = const [],
    String? photoPath,
    MemoryMediaType mediaType = MemoryMediaType.text,
    String? mediaPath,
    int? mediaDurationSeconds,
    List<String> hashtags = const [],
  }) async {
    final created = await client.memory.pinMemory(
      placeId,
      category,
      language,
      title,
      body,
      source,
      permissionConfirmed,
      photoPath: photoPath,
      mediaType: mediaType,
      mediaPath: mediaPath,
      mediaDurationSeconds: mediaDurationSeconds,
      hashtags: hashtags,
    );

    if (_activeDetail != null && _activeDetail!.place.id == placeId) {
      await loadPlaceDetail(placeId, viewerLanguage);
    }
    await loadPlaces(
      userLatitude: userLatitude,
      userLongitude: userLongitude,
      favouriteTags: favouriteTags,
    );

    return created;
  }
}
