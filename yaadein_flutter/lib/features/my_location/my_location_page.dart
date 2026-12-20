import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../client.dart';
import '../../core/app_constants.dart';
import '../../core/app_strings.dart';
import '../../core/app_theme.dart';
import '../../providers/location_provider.dart';
import '../../providers/places_provider.dart';
import '../../providers/session_provider.dart';
import '../../widgets/nearby_memory_card.dart';
import '../../widgets/simulate_walk_sheet.dart';
import '../../widgets/state_views.dart';
import '../../widgets/venue_switcher_sheet.dart';
import '../location/location_permission_page.dart';
import '../place_detail/place_detail_page.dart';
import '../places/widgets/places_map_view.dart';

/// Redesigned "My Location" tab:
/// - Horizontally scrolling 11-hashtag multi-select filter row (+ "All")
/// - Scrolling feed of sourced memories within 1 km (nearest first)
/// - Fixed 140x140 square mini-map in the top-right corner (tapping opens
///   the full-screen map; tapping the blue dot there opens spot memories)
class MyLocationPage extends StatefulWidget {
  final SessionProvider sessionProvider;
  final PlacesProvider placesProvider;
  final LocationProvider locationProvider;
  final VoidCallback onBackPressed;

  const MyLocationPage({
    super.key,
    required this.sessionProvider,
    required this.placesProvider,
    required this.locationProvider,
    required this.onBackPressed,
  });

  @override
  State<MyLocationPage> createState() => _MyLocationPageState();
}

class _MyLocationPageState extends State<MyLocationPage> {
  final Set<String> _selectedHashtags = <String>{};
  final MapController _miniMapController = MapController();

  List<NearbyMemoryItem> _memories = const [];
  bool _isLoading = true;
  String? _error;

  double _lastFetchedLat = 0;
  double _lastFetchedLng = 0;

  @override
  void initState() {
    super.initState();
    widget.locationProvider.addListener(_onLocationChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadNearbyMemories());
  }

  @override
  void dispose() {
    widget.locationProvider.removeListener(_onLocationChanged);
    super.dispose();
  }

  void _onLocationChanged() {
    final lat = widget.locationProvider.latitude;
    final lng = widget.locationProvider.longitude;
    _miniMapController.move(LatLng(lat, lng), 14.0);

    // Re-fetch feed when position moves noticeably (> ~50 m).
    if ((lat - _lastFetchedLat).abs() > 0.0005 ||
        (lng - _lastFetchedLng).abs() > 0.0005) {
      _loadNearbyMemories();
    }
  }

  Future<void> _loadNearbyMemories() async {
    final lat = widget.locationProvider.latitude;
    final lng = widget.locationProvider.longitude;
    _lastFetchedLat = lat;
    _lastFetchedLng = lng;

    if (mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    try {
      final items = await client.memory.getNearbyMemories(
        lat,
        lng,
        1000.0,
        hashtags: _selectedHashtags.toList(),
        limit: 30,
        offset: 0,
      );
      if (!mounted) return;
      setState(() => _memories = items);
    } catch (e) {
      debugPrint('getNearbyMemories failed: $e');
      if (!mounted) return;
      setState(() {
        _error = 'Could not load nearby memories right now.';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _openPlace(Place place) {
    final placeId = place.id;
    if (placeId == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PlaceDetailPage(
          placeId: placeId,
          initialPlace: place,
          sessionProvider: widget.sessionProvider,
          placesProvider: widget.placesProvider,
          locationProvider: widget.locationProvider,
        ),
      ),
    );
  }

  Future<void> _openVenueSwitcher() async {
    final chosen = await showVenueSwitcherSheet(
      context,
      current: widget.locationProvider.activeVenue,
    );
    if (chosen != null) {
      widget.locationProvider.selectVenue(chosen);
      await _loadNearbyMemories();
    }
  }

  Future<void> _openSimulateWalk() async {
    if (widget.placesProvider.places.isEmpty) return;
    final target = await showSimulateWalkSheet(
      context,
      places: widget.placesProvider.places,
      language: widget.sessionProvider.language,
    );
    if (target != null) {
      widget.locationProvider.startSimulatedWalk(target);
      await _loadNearbyMemories();
    }
  }

  Future<void> _openGpsPermission() async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => LocationPermissionPage(
          locationProvider: widget.locationProvider,
          onUseVenueFallback: _openVenueSwitcher,
          onOpenSimulateWalk: _openSimulateWalk,
        ),
      ),
    );
  }

  void _openFullMap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _FullMapScreen(
          sessionProvider: widget.sessionProvider,
          placesProvider: widget.placesProvider,
          locationProvider: widget.locationProvider,
          onOpenPlace: _openPlace,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.sessionProvider,
        widget.placesProvider,
        widget.locationProvider,
      ]),
      builder: (context, _) {
        final lang = widget.sessionProvider.language;
        final gpsError = widget.locationProvider.statusError;
        final isGpsLoading =
            widget.locationProvider.permissionState ==
            LocationPermissionState.loading;
        final userPoint = LatLng(
          widget.locationProvider.latitude,
          widget.locationProvider.longitude,
        );

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_rounded),
              iconSize: 24,
              style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
              onPressed: widget.onBackPressed,
            ),
            title: Text(AppStrings.navMyLocation(lang)),
            actions: [
              IconButton(
                tooltip: 'Simulate walking',
                onPressed: _openSimulateWalk,
                icon: Icon(
                  Icons.directions_walk_rounded,
                  color: widget.locationProvider.isSimulatingWalk
                      ? const Color(0xFF2563EB)
                      : YaadeinColors.ink,
                ),
              ),
              IconButton(
                tooltip: 'Use Live GPS',
                onPressed: isGpsLoading ? null : _openGpsPermission,
                icon: Icon(
                  Icons.my_location_rounded,
                  color:
                      widget.locationProvider.mode ==
                          LocationSourceMode.liveGps
                      ? const Color(0xFF2563EB)
                      : YaadeinColors.ink,
                ),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (gpsError != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: YaadeinColors.terracotta.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: YaadeinColors.terracotta.withValues(
                            alpha: 0.35,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_off_rounded,
                            size: 18,
                            color: YaadeinColors.terracottaDark,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              gpsError,
                              style: const TextStyle(
                                fontSize: 12,
                                color: YaadeinColors.terracottaDark,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: isGpsLoading
                                ? null
                                : widget.locationProvider.requestAndStartGps,
                            child: const Text('Try again'),
                          ),
                        ],
                      ),
                    ),
                  ),

                // 11-hashtag horizontal multi-select strip + "All".
                SizedBox(
                  height: 44,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(AppStrings.allLabel(lang)),
                          selected: _selectedHashtags.isEmpty,
                          selectedColor: YaadeinColors.ink,
                          backgroundColor: YaadeinColors.card,
                          labelStyle: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: _selectedHashtags.isEmpty
                                ? Colors.white
                                : YaadeinColors.ink,
                          ),
                          side: const BorderSide(color: YaadeinColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                          onSelected: (_) {
                            setState(() => _selectedHashtags.clear());
                            _loadNearbyMemories();
                          },
                        ),
                      ),
                      ...kMemoryHashtags.map((tag) {
                        final selected = _selectedHashtags.contains(tag);
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text('#$tag'),
                            selected: selected,
                            selectedColor: YaadeinColors.terracotta,
                            backgroundColor: YaadeinColors.card,
                            checkmarkColor: Colors.white,
                            labelStyle: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: selected
                                  ? Colors.white
                                  : YaadeinColors.ink,
                            ),
                            side: BorderSide(
                              color: selected
                                  ? YaadeinColors.terracotta
                                  : YaadeinColors.border,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            onSelected: (val) {
                              setState(() {
                                if (val) {
                                  _selectedHashtags.add(tag);
                                } else {
                                  _selectedHashtags.remove(tag);
                                }
                              });
                              _loadNearbyMemories();
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 6),

                // Feed + fixed 140x140 top-right square mini-map.
                Expanded(
                  child: Stack(
                    children: [
                      _buildFeed(lang),
                      Positioned(
                        top: 8,
                        right: 12,
                        child: _MiniSquareMap(
                          controller: _miniMapController,
                          userPoint: userPoint,
                          places: widget.placesProvider.places,
                          onTap: _openFullMap,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFeed(AppLanguage lang) {
    if (_isLoading && _memories.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: YaadeinColors.terracotta),
      );
    }

    if (_error != null) {
      return ErrorStateView(
        message: _error!,
        onRetry: _loadNearbyMemories,
      );
    }

    return RefreshIndicator(
      color: YaadeinColors.terracotta,
      onRefresh: _loadNearbyMemories,
      child: _memories.isEmpty
          ? ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                // Reserve space beside the 140x140 mini-map.
                const Padding(
                  padding: EdgeInsets.only(right: 152, bottom: 24),
                  child: _FeedHeaderSummary(count: 0),
                ),
                const SizedBox(height: 36),
                const EmptyStateView(
                  icon: Icons.explore_off_rounded,
                  title: 'No nearby memories found',
                  message:
                      'Try clearing hashtag filters, moving closer, or switching demo venue.',
                ),
              ],
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              itemCount: _memories.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == 0) {
                  // Top header sits cleanly to the left of the 140x140 mini-map
                  // with enough vertical height so cards never sit behind it.
                  return ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 144),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 152, top: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FeedHeaderSummary(count: _memories.length),
                          const SizedBox(height: 8),
                          Text(
                            widget.locationProvider.modeLabel,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(color: YaadeinColors.terracotta),
                          ),
                          if (widget.locationProvider.mode ==
                              LocationSourceMode.venueAnchor)
                            TextButton.icon(
                              onPressed: _openGpsPermission,
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                visualDensity: VisualDensity.compact,
                              ),
                              icon: const Icon(
                                Icons.my_location_rounded,
                                size: 14,
                              ),
                              label: const Text(
                                'Enable Live GPS',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }

                final item = _memories[index - 1];
                return NearbyMemoryCard(
                  item: item,
                  language: lang,
                  onOpenPlace: () => _openPlace(item.place),
                );
              },
            ),
    );
  }
}

class _FeedHeaderSummary extends StatelessWidget {
  final int count;

  const _FeedHeaderSummary({required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nearby Memories',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          count == 1
              ? '1 sourced story within 1 km'
              : '$count sourced stories within 1 km (nearest first)',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}

class _MiniSquareMap extends StatelessWidget {
  final MapController controller;
  final LatLng userPoint;
  final List<PlaceSummary> places;
  final VoidCallback onTap;

  const _MiniSquareMap({
    required this.controller,
    required this.userPoint,
    required this.places,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.22),
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            border: Border.all(color: YaadeinColors.border, width: 1.5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              AbsorbPointer(
                child: FlutterMap(
                  mapController: controller,
                  options: MapOptions(
                    initialCenter: userPoint,
                    initialZoom: 13.8,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.none,
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.yaadein.app',
                    ),
                    CircleLayer(
                      circles: [
                        CircleMarker(
                          point: userPoint,
                          radius: kNearbyPromptRadiusMeters,
                          useRadiusInMeter: true,
                          color: const Color(0xFF2563EB).withValues(alpha: 0.1),
                          borderColor: const Color(
                            0xFF2563EB,
                          ).withValues(alpha: 0.45),
                          borderStrokeWidth: 1.2,
                        ),
                      ],
                    ),
                    MarkerLayer(
                      markers: [
                        ...places.map(
                          (p) => Marker(
                            point: LatLng(p.place.latitude, p.place.longitude),
                            width: 12,
                            height: 12,
                            child: Container(
                              decoration: BoxDecoration(
                                color: YaadeinColors.terracotta,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Marker(
                          point: userPoint,
                          width: 16,
                          height: 16,
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF2563EB),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 6,
                bottom: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: YaadeinColors.ink.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.open_in_full_rounded,
                        size: 10,
                        color: Colors.white,
                      ),
                      SizedBox(width: 3),
                      Text(
                        'Map',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FullMapScreen extends StatelessWidget {
  final SessionProvider sessionProvider;
  final PlacesProvider placesProvider;
  final LocationProvider locationProvider;
  final ValueChanged<Place> onOpenPlace;

  const _FullMapScreen({
    required this.sessionProvider,
    required this.placesProvider,
    required this.locationProvider,
    required this.onOpenPlace,
  });

  Future<void> _showSpotMemories(BuildContext context) async {
    final lang = sessionProvider.language;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: YaadeinColors.parchment,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return FutureBuilder<List<NearbyMemoryItem>>(
          future: client.memory.getNearbyMemories(
            locationProvider.latitude,
            locationProvider.longitude,
            250.0,
            hashtags: const [],
            limit: 15,
            offset: 0,
          ),
          builder: (context, snapshot) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Memories at your spot',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Close',
                          onPressed: () => Navigator.of(sheetCtx).pop(),
                          icon: const Icon(Icons.close_rounded),
                          style: IconButton.styleFrom(
                            backgroundColor: YaadeinColors.cardMuted,
                            minimumSize: const Size(44, 44),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (snapshot.connectionState == ConnectionState.waiting)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 28),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: YaadeinColors.terracotta,
                          ),
                        ),
                      )
                    else if (snapshot.hasError)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text('Could not load memories at your spot.'),
                      )
                    else if (!snapshot.hasData || snapshot.data!.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          'No sourced memories within 250 m of your current spot yet.',
                        ),
                      )
                    else
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 420),
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: snapshot.data!.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, idx) {
                            final item = snapshot.data![idx];
                            return NearbyMemoryCard(
                              item: item,
                              language: lang,
                              onOpenPlace: () {
                                Navigator.of(sheetCtx).pop();
                                onOpenPlace(item.place);
                              },
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        sessionProvider,
        placesProvider,
        locationProvider,
      ]),
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_rounded),
              iconSize: 24,
              style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            title: Text(AppStrings.navMyLocation(sessionProvider.language)),
          ),
          body: SafeArea(
            top: false,
            child: PlacesMapView(
              places: placesProvider.places,
              userLatitude: locationProvider.latitude,
              userLongitude: locationProvider.longitude,
              accuracyMeters: locationProvider.accuracyMeters,
              locationMode: locationProvider.mode,
              language: sessionProvider.language,
              onSelectPlace: onOpenPlace,
              onBlueDotTap: () => _showSpotMemories(context),
            ),
          ),
        );
      },
    );
  }
}
