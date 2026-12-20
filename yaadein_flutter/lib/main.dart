import 'package:flutter/material.dart';

import 'client.dart';
import 'core/app_theme.dart';
import 'features/join/join_page.dart';
import 'features/shell/main_shell_page.dart';
import 'providers/location_provider.dart';
import 'providers/places_provider.dart';
import 'providers/session_provider.dart';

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
    _sessionProvider.dispose();
    _placesProvider.dispose();
    _locationProvider.dispose();
    super.dispose();
  }

  void _onSessionChanged() {
    if (!_sessionProvider.isJoined && !_sessionProvider.isBootstrapping) {
      // Clear any pushed routes so Back on Join cannot return to a logged-in screen.
      _navigatorKey.currentState?.popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'Yaadein',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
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
            sessionProvider: _sessionProvider,
            placesProvider: _placesProvider,
            locationProvider: _locationProvider,
          );
        },
      ),
    );
  }
}
