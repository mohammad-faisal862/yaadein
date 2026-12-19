import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../providers/session_provider.dart';

/// Returns true only on web, desktop, or App Studio preview.
/// Hidden on real Android and iOS builds where system buttons exist.
bool shouldShowPreviewSystemBar() {
  if (kIsWeb) return true;
  return defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.linux;
}

/// Slim dark Android-style 3-button bar (◁ Back · ○ Home · □ Menu) shown at
/// the very bottom on web/desktop/App Studio preview only.
class PreviewSystemBar extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onHome;
  final VoidCallback onMenu;

  const PreviewSystemBar({
    super.key,
    required this.onBack,
    required this.onHome,
    required this.onMenu,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: YaadeinColors.ink,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 44,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _SystemNavButton(
                tooltip: 'Back',
                onTap: onBack,
                shape: _NavShape.triangle,
              ),
              _SystemNavButton(
                tooltip: 'Home (Explore)',
                onTap: onHome,
                shape: _NavShape.circle,
              ),
              _SystemNavButton(
                tooltip: 'Menu',
                onTap: onMenu,
                shape: _NavShape.square,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _NavShape { triangle, circle, square }

class _SystemNavButton extends StatelessWidget {
  final String tooltip;
  final VoidCallback onTap;
  final _NavShape shape;

  const _SystemNavButton({
    required this.tooltip,
    required this.onTap,
    required this.shape,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: tooltip,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: SizedBox(
          width: 64,
          height: 44,
          child: Center(
            child: CustomPaint(
              size: const Size(16, 16),
              painter: _NavShapePainter(shape: shape),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavShapePainter extends CustomPainter {
  final _NavShape shape;

  _NavShapePainter({required this.shape});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.88)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeJoin = StrokeJoin.round;

    switch (shape) {
      case _NavShape.triangle:
        final path = Path()
          ..moveTo(size.width * 0.82, size.height * 0.12)
          ..lineTo(size.width * 0.14, size.height * 0.5)
          ..lineTo(size.width * 0.82, size.height * 0.88)
          ..close();
        canvas.drawPath(path, paint);
      case _NavShape.circle:
        canvas.drawCircle(
          Offset(size.width / 2, size.height / 2),
          size.width * 0.42,
          paint,
        );
      case _NavShape.square:
        final rect = Rect.fromLTWH(
          size.width * 0.12,
          size.height * 0.12,
          size.width * 0.76,
          size.height * 0.76,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(3)),
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(covariant _NavShapePainter oldDelegate) =>
      oldDelegate.shape != shape;
}

/// Quick menu sheet opened by the □ Menu button on the preview system bar.
Future<void> showPreviewMenuSheet(
  BuildContext context, {
  required SessionProvider sessionProvider,
  required VoidCallback onPinMemory,
  required VoidCallback onProfile,
  required VoidCallback onLogout,
}) {
  final lang = sessionProvider.language;
  final nickname = sessionProvider.profile?.nickname ?? 'Guest';

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: YaadeinColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Yaadein · $nickname',
                      style: Theme.of(sheetContext).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    icon: const Icon(Icons.close_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: YaadeinColors.cardMuted,
                      minimumSize: const Size(44, 44),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(
                  Icons.add_location_alt_rounded,
                  color: YaadeinColors.terracotta,
                ),
                title: Text(AppStrings.navPin(lang)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  onPinMemory();
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.person_outline_rounded,
                  color: YaadeinColors.indigo,
                ),
                title: Text(
                  '${AppStrings.navProfile(lang)} (language & tags)',
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  onProfile();
                },
              ),
              const Divider(color: YaadeinColors.border),
              ListTile(
                leading: const Icon(
                  Icons.logout_rounded,
                  color: YaadeinColors.terracottaDark,
                ),
                title: Text(
                  AppStrings.logOutLabel(lang),
                  style: const TextStyle(
                    color: YaadeinColors.terracottaDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  onLogout();
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
