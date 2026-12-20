import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../../client.dart';
import '../../../core/app_constants.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_theme.dart';
import '../../../providers/location_provider.dart';
import '../../../providers/places_provider.dart';
import '../../location/location_permission_page.dart';

/// Typed place search + "Use my location" + mini-map pin picker for Pin Memory.
/// Replaces the full-list dropdown with search-as-you-type (max 5 results) or
/// creating a new place with GPS / map-tap coordinates.
class PinPlaceSelector extends StatefulWidget {
  final AppLanguage viewerLanguage;
  final PlacesProvider placesProvider;
  final LocationProvider locationProvider;
  final Place? selectedPlace;
  final String newPlaceName;
  final double newLatitude;
  final double newLongitude;
  final bool enabled;
  final ValueChanged<Place?> onSelectedPlaceChanged;
  final ValueChanged<String> onNewPlaceNameChanged;
  final void Function(double lat, double lng) onNewCoordinatesChanged;

  const PinPlaceSelector({
    super.key,
    required this.viewerLanguage,
    required this.placesProvider,
    required this.locationProvider,
    required this.selectedPlace,
    required this.newPlaceName,
    required this.newLatitude,
    required this.newLongitude,
    required this.enabled,
    required this.onSelectedPlaceChanged,
    required this.onNewPlaceNameChanged,
    required this.onNewCoordinatesChanged,
  });

  @override
  State<PinPlaceSelector> createState() => _PinPlaceSelectorState();
}

class _PinPlaceSelectorState extends State<PinPlaceSelector> {
  final TextEditingController _nameController = TextEditingController();
  final MapController _miniMapController = MapController();
  Timer? _debounce;

  List<Place> _suggestions = const [];
  bool _isSearching = false;
  bool _matchedViaGps = false;

  @override
  void initState() {
    super.initState();
    if (widget.newPlaceName.isNotEmpty) {
      _nameController.text = widget.newPlaceName;
    }
  }

  @override
  void didUpdateWidget(covariant PinPlaceSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.newPlaceName != widget.newPlaceName &&
        _nameController.text != widget.newPlaceName &&
        widget.selectedPlace == null) {
      _nameController.text = widget.newPlaceName;
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _nameController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _matchedViaGps = false;
    widget.onNewPlaceNameChanged(value);
    if (widget.selectedPlace != null) {
      widget.onSelectedPlaceChanged(null);
    }

    _debounce?.cancel();
    final trimmed = value.trim();
    if (trimmed.length < 2) {
      setState(() {
        _suggestions = const [];
        _isSearching = false;
      });
      return;
    }

    setState(() => _isSearching = true);
    _debounce = Timer(const Duration(milliseconds: 240), () async {
      try {
        final results = await client.place.searchPlaces(trimmed);
        if (!mounted) return;
        setState(() {
          _suggestions = results.take(5).toList();
          _isSearching = false;
        });
      } catch (e) {
        debugPrint('searchPlaces failed: $e');
        if (!mounted) return;
        setState(() {
          _suggestions = const [];
          _isSearching = false;
        });
      }
    });
  }

  Future<void> _useMyLocation() async {
    FocusScope.of(context).unfocus();

    if (widget.locationProvider.mode != LocationSourceMode.liveGps) {
      final granted = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => LocationPermissionPage(
            locationProvider: widget.locationProvider,
            onUseVenueFallback: () {},
            onOpenSimulateWalk: () {},
          ),
        ),
      );
      if (!mounted) return;
      if (granted != true &&
          widget.locationProvider.mode != LocationSourceMode.liveGps) {
        // Still allow using current active coordinates if user fell back.
        return;
      }
    }

    final lat = widget.locationProvider.latitude;
    final lng = widget.locationProvider.longitude;

    // Check if any known place is within 150 m.
    Place? nearestMatch;
    double nearestDist = double.infinity;
    for (final item in widget.placesProvider.places) {
      final d = Geolocator.distanceBetween(
        lat,
        lng,
        item.place.latitude,
        item.place.longitude,
      );
      if (d <= kNearbyPromptRadiusMeters && d < nearestDist) {
        nearestDist = d;
        nearestMatch = item.place;
      }
    }

    if (nearestMatch != null) {
      setState(() {
        _matchedViaGps = true;
        _suggestions = const [];
        _nameController.text = AppStrings.placeName(
          nearestMatch!,
          widget.viewerLanguage,
        );
      });
      widget.onSelectedPlaceChanged(nearestMatch);
      widget.onNewCoordinatesChanged(
        nearestMatch.latitude,
        nearestMatch.longitude,
      );
      _miniMapController.move(
        LatLng(nearestMatch.latitude, nearestMatch.longitude),
        15.5,
      );
    } else {
      setState(() {
        _matchedViaGps = false;
        _suggestions = const [];
        _nameController.clear();
      });
      widget.onSelectedPlaceChanged(null);
      widget.onNewPlaceNameChanged('');
      widget.onNewCoordinatesChanged(lat, lng);
      _miniMapController.move(LatLng(lat, lng), 15.5);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'GPS locked! Type a name for this new place below.',
            ),
          ),
        );
      }
    }
  }

  void _selectSuggestion(Place place) {
    FocusScope.of(context).unfocus();
    setState(() {
      _matchedViaGps = false;
      _suggestions = const [];
      _nameController.text = AppStrings.placeName(place, widget.viewerLanguage);
    });
    widget.onSelectedPlaceChanged(place);
    widget.onNewCoordinatesChanged(place.latitude, place.longitude);
  }

  void _clearSelectedPlace() {
    setState(() {
      _matchedViaGps = false;
      _suggestions = const [];
      _nameController.clear();
    });
    widget.onSelectedPlaceChanged(null);
    widget.onNewPlaceNameChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final selected = widget.selectedPlace;
    final typedTrimmed = _nameController.text.trim();
    final isNewPlaceMode = selected == null && typedTrimmed.length >= 2;

    if (selected != null) {
      final name = AppStrings.placeName(selected, widget.viewerLanguage);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: YaadeinColors.brassSoft.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: YaadeinColors.brass.withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.place_rounded,
                  color: YaadeinColors.terracotta,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _matchedViaGps ? "You're at $name" : name,
                        style: textTheme.titleMedium,
                      ),
                      Text(
                        selected.areaLabel,
                        style: textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: widget.enabled ? _clearSelectedPlace : null,
                  child: const Text('Change'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _MiniPlaceMap(
            controller: _miniMapController,
            latitude: selected.latitude,
            longitude: selected.longitude,
            interactive: false,
            caption: 'Selected place location',
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: _nameController,
                enabled: widget.enabled,
                maxLength: 80,
                onChanged: _onQueryChanged,
                decoration: const InputDecoration(
                  hintText: 'Type a place name (min 2 chars)...',
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: YaadeinColors.terracotta,
                  ),
                  counterText: '',
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 52,
              child: OutlinedButton.icon(
                onPressed: widget.enabled ? _useMyLocation : null,
                icon: const Icon(
                  Icons.my_location_rounded,
                  size: 18,
                  color: Color(0xFF2563EB),
                ),
                label: const Text('Use GPS'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: YaadeinColors.ink,
                  side: const BorderSide(color: YaadeinColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Required: pick a matching place or add a new place (3–80 chars) using GPS or the map.',
          style: textTheme.bodyMedium?.copyWith(fontSize: 11.5),
        ),
        if (_isSearching)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: LinearProgressIndicator(
              color: YaadeinColors.terracotta,
              minHeight: 2,
            ),
          ),
        if (_suggestions.isNotEmpty) ...[
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: YaadeinColors.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: YaadeinColors.border),
            ),
            child: Column(
              children: _suggestions.map((place) {
                return ListTile(
                  dense: true,
                  leading: const Icon(
                    Icons.place_outlined,
                    size: 18,
                    color: YaadeinColors.terracotta,
                  ),
                  title: Text(
                    AppStrings.placeName(place, widget.viewerLanguage),
                    style: textTheme.titleMedium?.copyWith(fontSize: 13.5),
                  ),
                  subtitle: Text(
                    place.areaLabel,
                    style: textTheme.labelSmall,
                  ),
                  onTap: () => _selectSuggestion(place),
                );
              }).toList(),
            ),
          ),
        ] else if (isNewPlaceMode && !_isSearching) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: YaadeinColors.tagNature.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: YaadeinColors.tagNature.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.add_location_alt_outlined,
                  size: 16,
                  color: YaadeinColors.tagNature,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'New place: $typedTrimmed',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: YaadeinColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        if (isNewPlaceMode) ...[
          const SizedBox(height: 10),
          _MiniPlaceMap(
            controller: _miniMapController,
            latitude: widget.newLatitude,
            longitude: widget.newLongitude,
            interactive: true,
            caption: 'Tap anywhere on the map to move the new place pin',
            onPicked: widget.onNewCoordinatesChanged,
          ),
        ],
      ],
    );
  }
}

class _MiniPlaceMap extends StatelessWidget {
  final MapController controller;
  final double latitude;
  final double longitude;
  final bool interactive;
  final String caption;
  final void Function(double lat, double lng)? onPicked;

  const _MiniPlaceMap({
    required this.controller,
    required this.latitude,
    required this.longitude,
    required this.interactive,
    required this.caption,
    this.onPicked,
  });

  @override
  Widget build(BuildContext context) {
    final point = LatLng(latitude, longitude);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            height: 180,
            width: double.infinity,
            child: Stack(
              children: [
                FlutterMap(
                  mapController: controller,
                  options: MapOptions(
                    initialCenter: point,
                    initialZoom: 15.0,
                    minZoom: 3,
                    maxZoom: 19,
                    interactionOptions: InteractionOptions(
                      flags: interactive
                          ? InteractiveFlag.all
                          : InteractiveFlag.none,
                    ),
                    onTap: interactive && onPicked != null
                        ? (_, latLng) =>
                            onPicked!(latLng.latitude, latLng.longitude)
                        : null,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.yaadein.app',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: point,
                          width: 42,
                          height: 42,
                          child: const Icon(
                            Icons.location_pin,
                            size: 40,
                            color: YaadeinColors.terracotta,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                  left: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: YaadeinColors.ink.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$caption (${latitude.toStringAsFixed(4)}, ${longitude.toStringAsFixed(4)})',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
