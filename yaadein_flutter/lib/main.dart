import 'package:flutter/material.dart';

import 'client.dart';
import 'core/app_theme.dart';
import 'features/join/join_page.dart';
import 'features/shell/main_shell_page.dart';
import 'providers/location_provider.dart';
import 'providers/places_provider.dart';
import 'providers/session_provider.dart';
import 'widgets/preview_system_bar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const YaadeinApp());
}

class YaadeinApp extends StatefulWidget {
  const YaadeinApp({super.key});

  @override
  State<YaadeinApp> createState() => _YaadeinAppState();
}

class _YaadeinAppState extends State<YaadeinApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final GlobalKey<MainShellPageState> _shellKey =
      GlobalKey<MainShellPageState>();
  final ValueNotifier<int> _tabIndexNotifier = ValueNotifier<int>(0);
  final SessionProvider _sessionProvider = SessionProvider();
  final PlacesProvider _placesProvider = PlacesProvider();
  final LocationProvider _locationProvider = LocationProvider();

  @override
  void initState() {
    super.initState();
    _sessionProvider.addListener(_onSessionChanged);
    _sessionProvider.initialize();
  }

  @override
  void dispose() {
    _sessionProvider.removeListener(_onSessionChanged);
    _tabIndexNotifier.dispose();
    _sessionProvider.dispose();
    _placesProvider.dispose();
    _locationProvider.dispose();
    super.dispose();
  }

  void _onSessionChanged() {
    if (!_sessionProvider.isJoined && !_sessionProvider.isBootstrapping) {
      // Clear any pushed routes so Back on Join cannot return to a logged-in screen.
      _navigatorKey.currentState?.popUntil((route) => route.isFirst);
      _tabIndexNotifier.value = 0;
    }
  }

  Future<void> _handlePreviewBack() async {
    final nav = _navigatorKey.currentState;
    if (nav != null && nav.canPop()) {
      await nav.maybePop();
      return;
    }
    await _shellKey.currentState?.handleBackPressed();
  }

  void _handlePreviewHome() {
    _navigatorKey.currentState?.popUntil((route) => route.isFirst);
    _tabIndexNotifier.value = 0;
  }

  void _handlePreviewMenu() {
    final overlayContext = _navigatorKey.currentContext;
    if (overlayContext == null) return;
    showPreviewMenuSheet(
      overlayContext,
      sessionProvider: _sessionProvider,
      onPinMemory: () {
        _navigatorKey.currentState?.popUntil((route) => route.isFirst);
        _tabIndexNotifier.value = 1;
      },
      onProfile: () {
        _navigatorKey.currentState?.popUntil((route) => route.isFirst);
        _tabIndexNotifier.value = 2;
      },
      onLogout: _sessionProvider.signOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'Yaadein',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();
        return ListenableBuilder(
          listenable: _sessionProvider,
          builder: (context, _) {
            final showBar =
                shouldShowPreviewSystemBar() &&
                _sessionProvider.isJoined &&
                !_sessionProvider.isBootstrapping;

            if (!showBar) return child;

            return Column(
              children: [
                Expanded(child: child),
                PreviewSystemBar(
                  onBack: _handlePreviewBack,
                  onHome: _handlePreviewHome,
                  onMenu: _handlePreviewMenu,
                ),
              ],
            );
          },
        );
      },
      home: ListenableBuilder(
        listenable: _sessionProvider,
        builder: (context, _) {
          if (_sessionProvider.isBootstrapping) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(
                  color: YaadeinColors.terracotta,
                ),
              ),
            );
          }

          if (!_sessionProvider.isJoined) {
            return JoinPage(sessionProvider: _sessionProvider);
          }

          return MainShellPage(
            key: _shellKey,
            sessionProvider: _sessionProvider,
            placesProvider: _placesProvider,
            locationProvider: _locationProvider,
            tabIndexNotifier: _tabIndexNotifier,
          );
        },
      ),
    );
  }
}
