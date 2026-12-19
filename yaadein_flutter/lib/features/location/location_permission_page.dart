import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/app_theme.dart';
import '../../providers/location_provider.dart';

/// Pre-permission explanation screen shown *before* requesting OS/browser GPS
/// permission ("while using the app" only).
class LocationPermissionPage extends StatelessWidget {
  final LocationProvider locationProvider;
  final VoidCallback onUseVenueFallback;
  final VoidCallback onOpenSimulateWalk;

  const LocationPermissionPage({
    super.key,
    required this.locationProvider,
    required this.onUseVenueFallback,
    required this.onOpenSimulateWalk,
  });

  Future<void> _tryEnableGps(BuildContext context) async {
    final ok = await locationProvider.requestAndStartGps();
    if (!context.mounted) return;

    if (ok) {
      Navigator.of(context).pop(true);
      return;
    }

    if (!kIsWeb &&
        locationProvider.permissionState ==
            LocationPermissionState.serviceDisabled) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: YaadeinColors.card,
          title: const Text('Turn on location to see stories near you'),
          content: const Text(
            'Your device location service is currently turned off. Enable it in Settings or use Simulate Walking / Venue Switcher.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: YaadeinColors.terracotta,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                await Geolocator.openLocationSettings();
              },
              child: const Text('Open Location Settings'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: locationProvider,
      builder: (context, _) {
        final state = locationProvider.permissionState;
        final isLoading = state == LocationPermissionState.loading;
        final error = locationProvider.statusError;
        final hasRetryableError =
            state == LocationPermissionState.denied ||
            state == LocationPermissionState.deniedForever ||
            state == LocationPermissionState.serviceDisabled ||
            state == LocationPermissionState.timeout ||
            state == LocationPermissionState.error;

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_rounded),
              iconSize: 24,
              style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            title: const Text('Nearby Location'),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2563EB).withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.my_location_rounded,
                          color: Color(0xFF2563EB),
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Discover stories around your footsteps',
                        style: textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Yaadein uses your location only while you are using the app to:',
                        style: textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 14),
                      const _ReasonRow(
                        icon: Icons.sort_rounded,
                        text: 'Sort nearby places and map pins nearest first.',
                      ),
                      const SizedBox(height: 10),
                      const _ReasonRow(
                        icon: Icons.notifications_active_outlined,
                        text:
                            'Show a gentle prompt when you walk within 150 m of a place matching your favourite tags.',
                      ),
                      const SizedBox(height: 10),
                      const _ReasonRow(
                        icon: Icons.shield_outlined,
                        text:
                            'Privacy first: your GPS coordinates stay on your device and are never stored on our server.',
                      ),
                      if (error != null) ...[
                        const SizedBox(height: 18),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: YaadeinColors.terracotta.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: YaadeinColors.terracotta.withValues(
                                alpha: 0.35,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.location_off_rounded,
                                    color: YaadeinColors.terracottaDark,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      error,
                                      style: const TextStyle(
                                        color: YaadeinColors.terracottaDark,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (!kIsWeb &&
                                  state ==
                                      LocationPermissionState.deniedForever) ...[
                                const SizedBox(height: 10),
                                OutlinedButton.icon(
                                  onPressed: Geolocator.openAppSettings,
                                  icon: const Icon(
                                    Icons.settings_outlined,
                                    size: 16,
                                  ),
                                  label: const Text('Open App Settings'),
                                ),
                              ],
                              if (!kIsWeb &&
                                  state ==
                                      LocationPermissionState
                                          .serviceDisabled) ...[
                                const SizedBox(height: 10),
                                OutlinedButton.icon(
                                  onPressed: Geolocator.openLocationSettings,
                                  icon: const Icon(
                                    Icons.settings_outlined,
                                    size: 16,
                                  ),
                                  label: const Text('Open Location Settings'),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: isLoading
                            ? null
                            : () => _tryEnableGps(context),
                        icon: isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                  color: Colors.white,
                                ),
                              )
                            : Icon(
                                hasRetryableError
                                    ? Icons.refresh_rounded
                                    : Icons.gps_fixed_rounded,
                                size: 18,
                              ),
                        label: Text(
                          isLoading
                              ? 'Getting your location...'
                              : hasRetryableError
                              ? 'Try again'
                              : 'Allow While Using App',
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: isLoading
                            ? null
                            : () {
                                Navigator.of(context).pop(false);
                                onOpenSimulateWalk();
                              },
                        icon: const Icon(Icons.directions_walk_rounded, size: 18),
                        label: const Text('Simulate Walking (Demo Mode)'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: YaadeinColors.ink,
                          side: const BorderSide(color: YaadeinColors.border),
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                Navigator.of(context).pop(false);
                                onUseVenueFallback();
                              },
                        style: TextButton.styleFrom(
                          minimumSize: const Size(double.infinity, 44),
                        ),
                        child: const Text('Use Venue Switcher instead'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ReasonRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ReasonRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: YaadeinColors.terracotta),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: YaadeinColors.ink,
            ),
          ),
        ),
      ],
    );
  }
}
