import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../core/app_constants.dart';

enum LocationSourceMode { venueAnchor, liveGps, simulatedWalk }

enum LocationPermissionState {
  idle,
  loading,
  granted,
  denied,
  deniedForever,
  serviceDisabled,
  timeout,
  error,
}

/// Manages client-side user location (real GPS, simulated walking, or venue
/// fallback). User coordinates are never stored on the server.
class LocationProvider extends ChangeNotifier {
  LocationSourceMode _mode = LocationSourceMode.venueAnchor;
  LocationPermissionState _permissionState = LocationPermissionState.idle;
  VenuePreset _activeVenue = kVenuePresets.first;

  double _latitude = kVenuePresets.first.latitude;
  double _longitude = kVenuePresets.first.longitude;
  double? _accuracyMeters;
  String? _statusError;

  StreamSubscription<Position>? _positionSub;
  Timer? _walkTimer;
  Place? _walkTarget;

  LocationSourceMode get mode => _mode;
  LocationPermissionState get permissionState => _permissionState;
  VenuePreset get activeVenue => _activeVenue;
  double get latitude => _latitude;
  double get longitude => _longitude;
  double? get accuracyMeters => _accuracyMeters;
  String? get statusError => _statusError;
  Place? get walkTarget => _walkTarget;
  bool get isSimulatingWalk => _mode == LocationSourceMode.simulatedWalk;

  String get modeLabel {
    switch (_mode) {
      case LocationSourceMode.venueAnchor:
        return _activeVenue.label;
      case LocationSourceMode.liveGps:
        return 'Live GPS';
      case LocationSourceMode.simulatedWalk:
        return 'Walking to ${_walkTarget?.nameEn ?? 'place'}';
    }
  }

  /// Selects a fallback Hyderabad venue preset and stops GPS/walking.
  void selectVenue(VenuePreset venue) {
    _stopStreams();
    _activeVenue = venue;
    _mode = LocationSourceMode.venueAnchor;
    _walkTarget = null;
    _latitude = venue.latitude;
    _longitude = venue.longitude;
    _accuracyMeters = null;
    _statusError = null;
    notifyListeners();
  }

  /// Requests "while using the app" location permission and starts GPS updates.
  /// Never requests background ("always") permission, and never stores
  /// location on the server.
  Future<bool> requestAndStartGps() async {
    _permissionState = LocationPermissionState.loading;
    _statusError = null;
    notifyListeners();

    try {
      // Skip service-enabled check on web; browsers handle this internally.
      if (!kIsWeb) {
        final serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          _permissionState = LocationPermissionState.serviceDisabled;
          _statusError = 'Turn on location to see stories near you.';
          notifyListeners();
          return false;
        }
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        _permissionState = LocationPermissionState.denied;
        _statusError =
            'Location permission was denied. Tap Try again, or use Simulate Walking / Venue Switcher.';
        notifyListeners();
        return false;
      }

      if (permission == LocationPermission.deniedForever) {
        _permissionState = LocationPermissionState.deniedForever;
        _statusError = kIsWeb
            ? 'Location is blocked. Click the lock icon in the address bar and allow Location, then tap Try again.'
            : 'Location permission is permanently denied. Open App Settings to allow Location while using the app.';
        notifyListeners();
        return false;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      ).timeout(const Duration(seconds: 10));

      _stopStreams();
      _mode = LocationSourceMode.liveGps;
      _permissionState = LocationPermissionState.granted;
      _walkTarget = null;
      _latitude = pos.latitude;
      _longitude = pos.longitude;
      _accuracyMeters = pos.accuracy;
      _statusError = null;
      notifyListeners();

      _positionSub =
          Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 10,
            ),
          ).listen(
            (updated) {
              if (_mode != LocationSourceMode.liveGps) return;
              _latitude = updated.latitude;
              _longitude = updated.longitude;
              _accuracyMeters = updated.accuracy;
              notifyListeners();
            },
            onError: (Object err) {
              debugPrint('GPS stream error: $err');
            },
          );

      return true;
    } on TimeoutException {
      _permissionState = LocationPermissionState.timeout;
      _statusError =
          "We couldn't get your location. If you're in the preview window, open the app link in a normal browser tab, or use Simulate Walking / Venue Switcher.";
      notifyListeners();
      return false;
    } catch (e) {
      debugPrint('requestAndStartGps failed: $e');
      _permissionState = LocationPermissionState.error;
      _statusError =
          "We couldn't get your location. If you're in the preview window, open the app link in a normal browser tab, or use Simulate Walking / Venue Switcher.";
      notifyListeners();
      return false;
    }
  }

  /// Starts a simulated walk ~315 m away from [target] and steps closer toward
  /// it so nearby prompts (< 150 m) can be demoed reliably anywhere.
  void startSimulatedWalk(Place target) {
    _stopStreams();
    _walkTarget = target;
    _mode = LocationSourceMode.simulatedWalk;
    _accuracyMeters = null;
    _statusError = null;
    _latitude = target.latitude - 0.0020;
    _longitude = target.longitude - 0.0020;
    notifyListeners();

    _walkTimer = Timer.periodic(const Duration(milliseconds: 1200), (_) {
      stepSimulatedWalkCloser();
    });
  }

  /// Moves the simulated blue dot 30% closer to the target place.
  void stepSimulatedWalkCloser() {
    final target = _walkTarget;
    if (target == null || _mode != LocationSourceMode.simulatedWalk) return;

    final remaining = Geolocator.distanceBetween(
      _latitude,
      _longitude,
      target.latitude,
      target.longitude,
    );

    if (remaining <= 25) {
      _latitude = target.latitude;
      _longitude = target.longitude;
      _walkTimer?.cancel();
      _walkTimer = null;
      notifyListeners();
      return;
    }

    _latitude = _latitude + (target.latitude - _latitude) * 0.30;
    _longitude = _longitude + (target.longitude - _longitude) * 0.30;
    notifyListeners();
  }

  void stopSimulatedWalk() {
    _stopStreams();
    _walkTarget = null;
    _mode = LocationSourceMode.venueAnchor;
    _accuracyMeters = null;
    _latitude = _activeVenue.latitude;
    _longitude = _activeVenue.longitude;
    notifyListeners();
  }

  void clearError() {
    if (_statusError == null) return;
    _statusError = null;
    notifyListeners();
  }

  void _stopStreams() {
    _positionSub?.cancel();
    _positionSub = null;
    _walkTimer?.cancel();
    _walkTimer = null;
  }

  @override
  void dispose() {
    _stopStreams();
    super.dispose();
  }
}
