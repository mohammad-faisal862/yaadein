import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_strings.dart';
import '../../core/app_theme.dart';
import '../../providers/location_provider.dart';
import '../../providers/places_provider.dart';
import '../../providers/session_provider.dart';
import '../my_location/my_location_page.dart';
import '../pin_memory/pin_memory_page.dart';
import '../place_detail/place_detail_page.dart';
import '../places/places_home_page.dart';
import '../profile/profile_page.dart';

/// Root 4-tab shell shown after anonymous nickname join:
/// Explore · My Location · Pin Memory · Profile.
class MainShellPage extends StatefulWidget {
  final SessionProvider sessionProvider;
  final PlacesProvider placesProvider;
  final LocationProvider locationProvider;

  const MainShellPage({
    super.key,
    required this.sessionProvider,
    required this.placesProvider,
    required this.locationProvider,
  });

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  int _currentIndex = 0;

  void _handlePinnedFromTab(int placeId) {
    setState(() => _currentIndex = 0);
    final match = widget.placesProvider.places.where(
      (p) => p.place.id == placeId,
    );
    if (match.isEmpty || !mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PlaceDetailPage(
          placeId: placeId,
          initialPlace: match.first.place,
          sessionProvider: widget.sessionProvider,
          placesProvider: widget.placesProvider,
          locationProvider: widget.locationProvider,
        ),
      ),
    );
  }

  Future<void> _handleBackPressed() async {
    if (_currentIndex != 0) {
      setState(() => _currentIndex = 0);
      return;
    }

    final lang = widget.sessionProvider.language;
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: YaadeinColors.card,
        title: Text(AppStrings.exitTitle(lang)),
        content: Text(AppStrings.exitBody(lang)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(AppStrings.stayLabel(lang)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YaadeinColors.terracotta,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(AppStrings.exitLabel(lang)),
          ),
        ],
      ),
    );

    if (shouldExit == true) {
      await SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.sessionProvider,
      builder: (context, _) {
        final lang = widget.sessionProvider.language;

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              _handleBackPressed();
            }
          },
          child: Scaffold(
            body: IndexedStack(
              index: _currentIndex,
              children: [
                PlacesHomePage(
                  sessionProvider: widget.sessionProvider,
                  placesProvider: widget.placesProvider,
                  locationProvider: widget.locationProvider,
                ),
                MyLocationPage(
                  sessionProvider: widget.sessionProvider,
                  placesProvider: widget.placesProvider,
                  locationProvider: widget.locationProvider,
                  onBackPressed: () => setState(() => _currentIndex = 0),
                ),
                PinMemoryPage(
                  sessionProvider: widget.sessionProvider,
                  placesProvider: widget.placesProvider,
                  locationProvider: widget.locationProvider,
                  onSavedPlace: _handlePinnedFromTab,
                  onBackPressed: () => setState(() => _currentIndex = 0),
                ),
                ProfilePage(
                  sessionProvider: widget.sessionProvider,
                  onBackPressed: () => setState(() => _currentIndex = 0),
                ),
              ],
            ),
            bottomNavigationBar: Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: YaadeinColors.border),
                ),
              ),
              child: NavigationBar(
                selectedIndex: _currentIndex,
                backgroundColor: YaadeinColors.card,
                indicatorColor: YaadeinColors.terracotta.withValues(
                  alpha: 0.14,
                ),
                onDestinationSelected: (index) {
                  setState(() => _currentIndex = index);
                },
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.explore_outlined),
                    selectedIcon: const Icon(
                      Icons.explore_rounded,
                      color: YaadeinColors.terracotta,
                    ),
                    label: AppStrings.navExplore(lang),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.my_location_outlined),
                    selectedIcon: const Icon(
                      Icons.my_location_rounded,
                      color: YaadeinColors.terracotta,
                    ),
                    label: AppStrings.navMyLocation(lang),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.add_location_alt_outlined),
                    selectedIcon: const Icon(
                      Icons.add_location_alt_rounded,
                      color: YaadeinColors.terracotta,
                    ),
                    label: AppStrings.navPin(lang),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.person_outline_rounded),
                    selectedIcon: const Icon(
                      Icons.person_rounded,
                      color: YaadeinColors.terracotta,
                    ),
                    label: AppStrings.navProfile(lang),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
