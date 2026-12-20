import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../../core/app_constants.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_theme.dart';
import '../../../core/external_link.dart';
import '../../../providers/location_provider.dart';
import '../../../widgets/tag_chip.dart';

/// Standard OpenStreetMap tile view (no API key required) with zoom controls,
/// smooth locate animation, fit-all-places, zoom-based clustering, place name
/// labels at higher zoom, and the user's 150 m blue dot.
class PlacesMapView extends StatefulWidget {
  final List<PlaceSummary> places;
  final double userLatitude;
  final double userLongitude;
  final double? accuracyMeters;
  final LocationSourceMode locationMode;
  final AppLanguage language;
  final ValueChanged<Place> onSelectPlace;
  final VoidCallback? onBlueDotTap;

  const PlacesMapView({
    super.key,
    required this.places,
    required this.userLatitude,
    required this.userLongitude,
    this.accuracyMeters,
    required this.locationMode,
    required this.language,
    required this.onSelectPlace,
    this.onBlueDotTap,
  });

  @override
  State<PlacesMapView> createState() => _PlacesMapViewState();
}

class _PlacesMapViewState extends State<PlacesMapView>
    with TickerProviderStateMixin {
  final MapController _mapController = MapController();
  PlaceSummary? _selected;
  double _currentZoom = 12.6;

  @override
  void didUpdateWidget(covariant PlacesMapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final movedSignificantly =
        (oldWidget.userLatitude - widget.userLatitude).abs() > 0.004 ||
        (oldWidget.userLongitude - widget.userLongitude).abs() > 0.004 ||
        oldWidget.locationMode != widget.locationMode;
    if (movedSignificantly) {
      final targetZoom = widget.locationMode == LocationSourceMode.simulatedWalk
          ? 15.4
          : 13.2;
      _animateCamera(
        LatLng(widget.userLatitude, widget.userLongitude),
        targetZoom,
      );
    }
    if (_selected != null &&
        !widget.places.any((p) => p.place.id == _selected!.place.id)) {
      _selected = null;
    }
  }

  void _animateCamera(LatLng destCenter, double destZoom) {
    final camera = _mapController.camera;
    final latTween = Tween<double>(
      begin: camera.center.latitude,
      end: destCenter.latitude,
    );
    final lngTween = Tween<double>(
      begin: camera.center.longitude,
      end: destCenter.longitude,
    );
    final zoomTween = Tween<double>(
      begin: camera.zoom,
      end: destZoom.clamp(3.0, 19.0),
    );

    final controller = AnimationController(
      duration: const Duration(milliseconds: 420),
      vsync: this,
    );
    final animation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeOutCubic,
    );

    controller.addListener(() {
      _mapController.move(
        LatLng(latTween.evaluate(animation), lngTween.evaluate(animation)),
        zoomTween.evaluate(animation),
      );
    });
    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed ||
          status == AnimationStatus.dismissed) {
        controller.dispose();
      }
    });
    controller.forward();
  }

  void _zoomBy(double delta) {
    final camera = _mapController.camera;
    _animateCamera(camera.center, (camera.zoom + delta).clamp(3.0, 19.0));
  }

  void _fitAllPlaces() {
    final points = <LatLng>[
      ...widget.places.map(
        (p) => LatLng(p.place.latitude, p.place.longitude),
      ),
      LatLng(widget.userLatitude, widget.userLongitude),
    ];
    if (points.isEmpty) return;

    if (points.length == 1) {
      _animateCamera(points.first, 14.0);
      return;
    }

    final bounds = LatLngBounds.fromPoints(points);
    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: bounds,
        padding: const EdgeInsets.fromLTRB(52, 52, 76, 84),
      ),
    );
  }

  List<_PinCluster> _buildClusters() {
    if (widget.places.isEmpty) return const [];
    // Only cluster when zoomed out below 12.2 so nearby Old City pins stay
    // crisp and readable without overlapping.
    if (_currentZoom >= 12.2) {
      return widget.places
          .map(
            (item) => _PinCluster(
              center: LatLng(item.place.latitude, item.place.longitude),
              items: [item],
            ),
          )
          .toList();
    }

    // Distance threshold in degrees scaled by zoom level.
    final thresholdDeg = 0.012 * math.pow(2, 12.2 - _currentZoom);
    final clusters = <_PinCluster>[];

    for (final item in widget.places) {
      final point = LatLng(item.place.latitude, item.place.longitude);
      _PinCluster? target;
      for (final c in clusters) {
        final dLat = (c.center.latitude - point.latitude).abs();
        final dLng = (c.center.longitude - point.longitude).abs();
        if (dLat < thresholdDeg && dLng < thresholdDeg) {
          target = c;
          break;
        }
      }
      if (target != null) {
        target.items.add(item);
        final avgLat =
            target.items
                .map((e) => e.place.latitude)
                .reduce((a, b) => a + b) /
            target.items.length;
        final avgLng =
            target.items
                .map((e) => e.place.longitude)
                .reduce((a, b) => a + b) /
            target.items.length;
        target.center = LatLng(avgLat, avgLng);
      } else {
        clusters.add(_PinCluster(center: point, items: [item]));
      }
    }

    return clusters;
  }

  @override
  Widget build(BuildContext context) {
    final userPoint = LatLng(widget.userLatitude, widget.userLongitude);
    final showLabels = _currentZoom >= 13.6;
    final clusters = _buildClusters();

    final markers = <Marker>[
      ...clusters.map((cluster) {
        if (cluster.items.length > 1) {
          return Marker(
            point: cluster.center,
            width: 46,
            height: 46,
            child: GestureDetector(
              onTap: () {
                setState(() => _selected = null);
                _animateCamera(
                  cluster.center,
                  (_currentZoom + 2.2).clamp(3.0, 16.5),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: YaadeinColors.terracotta,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.28),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  '${cluster.items.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          );
        }

        final item = cluster.items.first;
        final place = item.place;
        final isSelected = _selected?.place.id == place.id;
        final primaryTag = place.tags.isNotEmpty
            ? place.tags.first
            : 'historical';
        final color = colorForTag(primaryTag);

        return Marker(
          point: LatLng(place.latitude, place.longitude),
          width: showLabels ? 150 : (isSelected ? 52 : 42),
          height: showLabels ? 68 : (isSelected ? 52 : 42),
          alignment: showLabels ? Alignment.topCenter : Alignment.center,
          child: GestureDetector(
            onTap: () => setState(() => _selected = item),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: isSelected ? 46 : 38,
                  height: isSelected ? 46 : 38,
                  decoration: BoxDecoration(
                    color: isSelected ? YaadeinColors.ink : color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: isSelected ? 3 : 2.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.24),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(
                    iconForTag(primaryTag),
                    size: isSelected ? 21 : 17,
                    color: Colors.white,
                  ),
                ),
                if (showLabels) ...[
                  const SizedBox(height: 3),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: YaadeinColors.border),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Text(
                      AppStrings.placeName(place, widget.language),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: YaadeinColors.ink,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }),
      // User's blue dot rendered on top (tappable to view spot memories).
      Marker(
        point: userPoint,
        width: 40,
        height: 40,
        child: GestureDetector(
          onTap: widget.onBlueDotTap,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF2563EB).withValues(alpha: 0.22),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2563EB).withValues(alpha: 0.45),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ];

    return PopScope(
      canPop: _selected == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _selected != null) {
          setState(() => _selected = null);
        }
      },
      child: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: userPoint,
              initialZoom: _currentZoom,
              minZoom: 3,
              maxZoom: 19,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all,
              ),
              onPositionChanged: (camera, _) {
                final z = camera.zoom;
                if ((z - _currentZoom).abs() > 0.15) {
                  setState(() => _currentZoom = z);
                }
              },
              onTap: (_, _) {
                if (_selected != null) setState(() => _selected = null);
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.yaadein.app',
              ),
              CircleLayer(
                circles: [
                  if (widget.locationMode == LocationSourceMode.liveGps &&
                      widget.accuracyMeters != null &&
                      widget.accuracyMeters! > 0)
                    CircleMarker(
                      point: userPoint,
                      radius: widget.accuracyMeters!.clamp(10.0, 500.0),
                      useRadiusInMeter: true,
                      color: const Color(0xFF2563EB).withValues(alpha: 0.12),
                      borderColor: const Color(
                        0xFF2563EB,
                      ).withValues(alpha: 0.25),
                      borderStrokeWidth: 1,
                    ),
                  CircleMarker(
                    point: userPoint,
                    radius: kNearbyPromptRadiusMeters,
                    useRadiusInMeter: true,
                    color: const Color(0xFF2563EB).withValues(alpha: 0.08),
                    borderColor: const Color(
                      0xFF2563EB,
                    ).withValues(alpha: 0.35),
                    borderStrokeWidth: 1.5,
                  ),
                ],
              ),
              MarkerLayer(markers: markers),
            ],
          ),

          // Right-side map controls: + / - zoom, Locate (blue dot), Show all places.
          Positioned(
            top: 12,
            right: 12,
            child: Column(
              children: [
                _MapControlGroup(
                  children: [
                    _MapControlButton(
                      tooltip: 'Zoom in',
                      icon: Icons.add_rounded,
                      onTap: () => _zoomBy(1.2),
                    ),
                    const Divider(height: 1, color: YaadeinColors.border),
                    _MapControlButton(
                      tooltip: 'Zoom out',
                      icon: Icons.remove_rounded,
                      onTap: () => _zoomBy(-1.2),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _MapControlGroup(
                  children: [
                    _MapControlButton(
                      tooltip: 'Center on my blue dot',
                      icon: Icons.my_location_rounded,
                      iconColor: const Color(0xFF2563EB),
                      onTap: () => _animateCamera(userPoint, 14.8),
                    ),
                    const Divider(height: 1, color: YaadeinColors.border),
                    _MapControlButton(
                      tooltip: 'Show all places',
                      icon: Icons.zoom_out_map_rounded,
                      iconColor: YaadeinColors.terracotta,
                      onTap: _fitAllPlaces,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Required attribution in bottom-right corner (lifted if preview card is open).
          Positioned(
            right: 10,
            bottom: _selected != null ? 186 : 8,
            child: InkWell(
              onTap: () => launchExternalLink(
                context,
                'https://www.openstreetmap.org/copyright',
              ),
              borderRadius: BorderRadius.circular(6),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: YaadeinColors.border.withValues(alpha: 0.7),
                  ),
                ),
                child: const Text(
                  '© OpenStreetMap contributors',
                  style: TextStyle(
                    fontSize: 9.5,
                    color: YaadeinColors.ink,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),

          if (_selected != null)
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: _SelectedPinCard(
                item: _selected!,
                language: widget.language,
                onOpen: () => widget.onSelectPlace(_selected!.place),
                onClose: () => setState(() => _selected = null),
              ),
            )
          else
            Positioned(
              left: 12,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: YaadeinColors.ink.withValues(alpha: 0.82),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Blue dot = you · 150 m ring',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PinCluster {
  LatLng center;
  final List<PlaceSummary> items;

  _PinCluster({required this.center, required this.items});
}

class _MapControlGroup extends StatelessWidget {
  final List<Widget> children;

  const _MapControlGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: YaadeinColors.card,
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: YaadeinColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: 42,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: children,
        ),
      ),
    );
  }
}

class _MapControlButton extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _MapControlButton({
    required this.tooltip,
    required this.icon,
    this.iconColor = YaadeinColors.ink,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 40,
          child: Icon(icon, size: 20, color: iconColor),
        ),
      ),
    );
  }
}

class _SelectedPinCard extends StatelessWidget {
  final PlaceSummary item;
  final AppLanguage language;
  final VoidCallback onOpen;
  final VoidCallback onClose;

  const _SelectedPinCard({
    required this.item,
    required this.language,
    required this.onOpen,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final place = item.place;

    return Card(
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.placeName(place, language),
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  formatDistance(item.distanceMeters),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: YaadeinColors.terracotta,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  tooltip: 'Close preview',
                  onPressed: onClose,
                  icon: const Icon(Icons.close_rounded, size: 20),
                  style: IconButton.styleFrom(
                    minimumSize: const Size(44, 44),
                    backgroundColor: YaadeinColors.cardMuted,
                  ),
                ),
              ],
            ),
            Text(
              AppStrings.placeDesc(place, language),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: place.tags
                        .take(2)
                        .map(
                          (tag) => TagChip(
                            tag: tag,
                            language: language,
                            compact: true,
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: onOpen,
                  style: FilledButton.styleFrom(
                    backgroundColor: YaadeinColors.terracotta,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    minimumSize: Size.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Open'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
