import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../../core/app_constants.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_theme.dart';
import '../../../providers/location_provider.dart';
import '../../../providers/places_provider.dart';
import '../../../providers/session_provider.dart';
import '../../../widgets/favourite_tags_sheet.dart';
import '../../../widgets/language_switcher.dart';
import '../../../widgets/nearby_prompt_banner.dart';
import '../../../widgets/simulate_walk_sheet.dart';
import '../../../widgets/state_views.dart';
import '../../../widgets/tag_chip.dart';
import '../../../widgets/venue_switcher_sheet.dart';
import '../location/location_permission_page.dart';
import '../place_detail/place_detail_page.dart';
import 'widgets/places_list_view.dart';
import 'widgets/places_map_view.dart';

/// Main Explore screen: GPS / Simulate Walking / Venue Switcher, favourite
/// tags & nearby 150 m prompts, canonical tag filters, and List / Map toggle.
class PlacesHomePage extends StatefulWidget {
  final SessionProvider sessionProvider;
  final PlacesProvider placesProvider;
  final LocationProvider locationProvider;

  const PlacesHomePage({
    super.key,
    required this.sessionProvider,
    required this.placesProvider,
    required this.locationProvider,
  });

  @override
  State<PlacesHomePage> createState() => _PlacesHomePageState();
}

class _PlacesHomePageState extends State<PlacesHomePage> {
  @override
  void initState() {
    super.initState();
    widget.locationProvider.addListener(_onLocationOrTagsChanged);
    widget.sessionProvider.addListener(_onLocationOrTagsChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _reloadPlaces();
    });
  }

  @override
  void dispose() {
    widget.locationProvider.removeListener(_onLocationOrTagsChanged);
    widget.sessionProvider.removeListener(_onLocationOrTagsChanged);
    super.dispose();
  }

  void _onLocationOrTagsChanged() {
    widget.placesProvider.recalculateDistances(
      userLatitude: widget.locationProvider.latitude,
      userLongitude: widget.locationProvider.longitude,
      favouriteTags:
          widget.sessionProvider.profile?.favouriteTags ?? const <String>[],
    );
  }

  Future<void> _reloadPlaces() {
    return widget.placesProvider.loadPlaces(
      userLatitude: widget.locationProvider.latitude,
      userLongitude: widget.locationProvider.longitude,
      favouriteTags:
          widget.sessionProvider.profile?.favouriteTags ?? const <String>[],
    );
  }

  Future<void> _switchVenue() async {
    final chosen = await showVenueSwitcherSheet(
      context,
      current: widget.locationProvider.activeVenue,
    );
    if (chosen != null) {
      widget.locationProvider.selectVenue(chosen);
    }
  }

  Future<void> _openLocationPermissionScreen() async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => LocationPermissionPage(
          locationProvider: widget.locationProvider,
          onUseVenueFallback: _switchVenue,
          onOpenSimulateWalk: _openSimulateWalk,
        ),
      ),
    );
  }

  Future<void> _openSimulateWalk() async {
    final places = widget.placesProvider.places;
    if (places.isEmpty) return;

    final target = await showSimulateWalkSheet(
      context,
      places: places,
      language: widget.sessionProvider.language,
    );
    if (target != null) {
      widget.locationProvider.startSimulatedWalk(target);
    }
  }

  Future<void> _openFavouriteTags() async {
    await showFavouriteTagsSheet(
      context,
      sessionProvider: widget.sessionProvider,
    );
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
        final profile = widget.sessionProvider.profile;
        final favTags = profile?.favouriteTags ?? const <String>[];
        final mode = widget.placesProvider.viewMode;
        final selectedTag = widget.placesProvider.selectedTag;
        final nearbyMatch = widget.placesProvider.findNearbyPrompt(favTags);
        final locationError = widget.locationProvider.statusError;

        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top identity + interests + language switcher bar.
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Yaadein',
                              style: Theme.of(context).textTheme.displaySmall
                                  ?.copyWith(fontSize: 26),
                            ),
                            if (profile != null)
                              Text(
                                'Exploring as ${profile.nickname}',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(fontSize: 12),
                              ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: _openFavouriteTags,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: favTags.isEmpty
                                ? YaadeinColors.terracotta.withValues(
                                    alpha: 0.12,
                                  )
                                : YaadeinColors.card,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: favTags.isEmpty
                                  ? YaadeinColors.terracotta
                                  : YaadeinColors.border,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.favorite_outline_rounded,
                                size: 14,
                                color: favTags.isEmpty
                                    ? YaadeinColors.terracotta
                                    : YaadeinColors.ink,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                favTags.isEmpty
                                    ? 'Interests'
                                    : '${favTags.length} tags',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      LanguageSwitcher(
                        value: lang,
                        onChanged: widget.sessionProvider.setLanguage,
                      ),
                    ],
                  ),
                ),

                // Location bar: Venue Switcher / GPS / Simulate Walk / List-Map toggle.
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: _switchVenue,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: YaadeinColors.card,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: YaadeinColors.border),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  widget.locationProvider.mode ==
                                          LocationSourceMode.liveGps
                                      ? Icons.gps_fixed_rounded
                                      : widget.locationProvider.isSimulatingWalk
                                      ? Icons.directions_walk_rounded
                                      : Icons.location_on_rounded,
                                  size: 16,
                                  color: widget.locationProvider.mode ==
                                          LocationSourceMode.venueAnchor
                                      ? YaadeinColors.terracotta
                                      : const Color(0xFF2563EB),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    widget.locationProvider.modeLabel,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: YaadeinColors.ink,
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.unfold_more_rounded,
                                  size: 16,
                                  color: YaadeinColors.inkMuted,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      _QuickIconBtn(
                        tooltip: 'Use GPS',
                        icon: Icons.my_location_rounded,
                        active:
                            widget.locationProvider.mode ==
                            LocationSourceMode.liveGps,
                        onTap: _openLocationPermissionScreen,
                      ),
                      const SizedBox(width: 6),
                      _QuickIconBtn(
                        tooltip: 'Simulate walking',
                        icon: Icons.directions_walk_rounded,
                        active: widget.locationProvider.isSimulatingWalk,
                        onTap: _openSimulateWalk,
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: YaadeinColors.cardMuted,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: YaadeinColors.border),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _ModeButton(
                              icon: Icons.view_agenda_outlined,
                              label: AppStrings.listLabel(lang),
                              selected: mode == PlacesViewMode.list,
                              onTap: () => widget.placesProvider.setViewMode(
                                PlacesViewMode.list,
                              ),
                            ),
                            _ModeButton(
                              icon: Icons.map_outlined,
                              label: AppStrings.mapLabel(lang),
                              selected: mode == PlacesViewMode.map,
                              onTap: () => widget.placesProvider.setViewMode(
                                PlacesViewMode.map,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Simulated walk bar (lets presenter step closer or stop).
                if (widget.locationProvider.isSimulatingWalk &&
                    widget.locationProvider.walkTarget != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2563EB).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF2563EB).withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.directions_walk_rounded,
                            size: 16,
                            color: Color(0xFF2563EB),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Simulating walk toward ${AppStrings.placeName(widget.locationProvider.walkTarget!, lang)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: YaadeinColors.ink,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed:
                                widget.locationProvider.stepSimulatedWalkCloser,
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                            ),
                            child: const Text('Step'),
                          ),
                          TextButton(
                            onPressed:
                                widget.locationProvider.stopSimulatedWalk,
                            style: TextButton.styleFrom(
                              foregroundColor: YaadeinColors.terracottaDark,
                              visualDensity: VisualDensity.compact,
                            ),
                            child: const Text('Stop'),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Location error fallback banner (e.g., permission denied).
                if (locationError != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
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
                          Expanded(
                            child: Text(
                              locationError,
                              style: const TextStyle(
                                fontSize: 12,
                                color: YaadeinColors.terracottaDark,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: widget.locationProvider.clearError,
                            icon: const Icon(Icons.close_rounded, size: 16),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                    ),
                  ),

                // Nearby 150 m prompt matching user's favourite tags.
                if (nearbyMatch != null)
                  NearbyPromptBanner(
                    match: nearbyMatch,
                    language: lang,
                    onTap: () => _openPlace(nearbyMatch.place),
                  ),

                // Canonical 5-tag horizontal filter strip.
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(AppStrings.allLabel(lang)),
                          selected: selectedTag == null,
                          onSelected: (_) => widget.placesProvider.setTagFilter(
                            null,
                            userLatitude: widget.locationProvider.latitude,
                            userLongitude: widget.locationProvider.longitude,
                            favouriteTags: favTags,
                          ),
                          selectedColor: YaadeinColors.ink,
                          backgroundColor: YaadeinColors.card,
                          labelStyle: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: selectedTag == null
                                ? Colors.white
                                : YaadeinColors.ink,
                          ),
                          side: const BorderSide(color: YaadeinColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                      ...kFavouriteTags.map(
                        (tag) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: TagChip(
                            tag: tag,
                            language: lang,
                            selected: selectedTag == tag,
                            onTap: () => widget.placesProvider.setTagFilter(
                              selectedTag == tag ? null : tag,
                              userLatitude: widget.locationProvider.latitude,
                              userLongitude: widget.locationProvider.longitude,
                              favouriteTags: favTags,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Main content area: List or Map.
                Expanded(
                  child: _buildBody(lang, mode),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(AppLanguage lang, PlacesViewMode mode) {
    if (widget.placesProvider.isLoadingPlaces &&
        widget.placesProvider.places.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: YaadeinColors.terracotta),
      );
    }

    if (widget.placesProvider.placesError != null) {
      return ErrorStateView(
        message: widget.placesProvider.placesError!,
        onRetry: _reloadPlaces,
      );
    }

    if (mode == PlacesViewMode.map) {
      return PlacesMapView(
        places: widget.placesProvider.places,
        userLatitude: widget.locationProvider.latitude,
        userLongitude: widget.locationProvider.longitude,
        accuracyMeters: widget.locationProvider.accuracyMeters,
        locationMode: widget.locationProvider.mode,
        language: lang,
        onSelectPlace: _openPlace,
      );
    }

    return PlacesListView(
      places: widget.placesProvider.places,
      language: lang,
      onSelectPlace: _openPlace,
      onRefresh: _reloadPlaces,
    );
  }
}

class _QuickIconBtn extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _QuickIconBtn({
    required this.tooltip,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? const Color(0xFF2563EB) : YaadeinColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(11),
        side: BorderSide(
          color: active ? const Color(0xFF2563EB) : YaadeinColors.border,
        ),
      ),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onTap,
        icon: Icon(
          icon,
          size: 18,
          color: active ? Colors.white : YaadeinColors.ink,
        ),
        constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ModeButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? YaadeinColors.ink : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: selected ? Colors.white : YaadeinColors.inkMuted,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : YaadeinColors.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
