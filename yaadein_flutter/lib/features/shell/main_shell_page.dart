import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_strings.dart';
import '../../core/app_theme.dart';
import '../../providers/location_provider.dart';
import '../../providers/places_provider.dart';
import '../../providers/session_provider.dart';
import '../pin_memory/pin_memory_page.dart';
import '../place_detail/place_detail_page.dart';
import '../places/places_home_page.dart';
import '../profile/profile_page.dart';

/// Root 3-tab shell shown after anonymous nickname join:
/// Explore (list/map) · Pin Memory · Profile.
class MainShellPage extends StatefulWidget {
  final SessionProvider sessionProvider;
  final PlacesProvider placesProvider;
  final LocationProvider locationProvider;
  final ValueNotifier<int> tabIndexNotifier;

  const MainShellPage({
    super.key,
    required this.sessionProvider,
    required this.placesProvider,
    required this.locationProvider,
    required this.tabIndexNotifier,
  });

  @override
  State<MainShellPage> createState() => MainShellPageState();
}

class MainShellPageState extends State<MainShellPage> {
  int get _currentIndex => widget.tabIndexNotifier.value;
  set _currentIndex(int value) => widget.tabIndexNotifier.value = value;

  void _handlePinnedFromTab(int placeId) {
    _currentIndex = 0;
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

  Future<void> handleBackPressed() async {
    if (_currentIndex != 0) {
      _currentIndex = 0;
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
      listenable: Listenable.merge([
        widget.sessionProvider,
        widget.tabIndexNotifier,
      ]),
      builder: (context, _) {
        final lang = widget.sessionProvider.language;

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              handleBackPressed();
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
                PinMemoryPage(
                  sessionProvider: widget.sessionProvider,
                  placesProvider: widget.placesProvider,
                  locationProvider: widget.locationProvider,
                  onSavedPlace: _handlePinnedFromTab,
                  onBackPressed: () => _currentIndex = 0,
                ),
                ProfilePage(
                  sessionProvider: widget.sessionProvider,
                  onBackPressed: () => _currentIndex = 0,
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
                  _currentIndex = index;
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
