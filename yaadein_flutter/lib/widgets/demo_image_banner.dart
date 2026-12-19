import 'package:flutter/material.dart';

import '../core/app_constants.dart';
import '../core/app_theme.dart';

/// Placeholder architectural/landscape header clearly stamped "DEMO IMAGE"
/// until properly credited or user-uploaded photos are attached.
class DemoImageBanner extends StatelessWidget {
  final String primaryTag;
  final String? yearLabel;
  final double height;
  final bool showDemoBadge;
  final BorderRadius borderRadius;

  const DemoImageBanner({
    super.key,
    required this.primaryTag,
    this.yearLabel,
    this.height = 148,
    this.showDemoBadge = true,
    this.borderRadius = const BorderRadius.vertical(top: Radius.circular(18)),
  });

  @override
  Widget build(BuildContext context) {
    final accent = colorForTag(primaryTag);
    final deep = Color.lerp(YaadeinColors.ink, accent, 0.35)!;
    final warm = Color.lerp(accent, YaadeinColors.brass, 0.28)!;

    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [deep, accent, warm],
                ),
              ),
            ),
            CustomPaint(
              painter: _DeccanArchPatternPainter(
                strokeColor: Colors.white.withValues(alpha: 0.16),
              ),
            ),
            // Subtle bottom scrim for badge readability.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.08),
                    Colors.black.withValues(alpha: 0.36),
                  ],
                ),
              ),
            ),
            Center(
              child: Icon(
                iconForTag(primaryTag),
                size: height * 0.32,
                color: Colors.white.withValues(alpha: 0.26),
              ),
            ),
            if (showDemoBadge)
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: YaadeinColors.ink.withValues(alpha: 0.78),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.photo_outlined,
                        size: 11,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'DEMO IMAGE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 9.5,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (yearLabel != null && yearLabel!.trim().isNotEmpty)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: YaadeinColors.brassSoft.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    yearLabel!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: YaadeinColors.ink,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DeccanArchPatternPainter extends CustomPainter {
  final Color strokeColor;

  _DeccanArchPatternPainter({required this.strokeColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final archCount = 4;
    final archWidth = size.width / archCount;

    for (var i = 0; i < archCount; i++) {
      final startX = i * archWidth;
      final midX = startX + archWidth / 2;
      final baseY = size.height * 0.96;
      final shoulderY = size.height * 0.56;
      final apexY = size.height * 0.24;

      final path = Path()
        ..moveTo(startX + 8, baseY)
        ..lineTo(startX + 8, shoulderY)
        ..quadraticBezierTo(startX + 10, apexY + 12, midX, apexY)
        ..quadraticBezierTo(
          startX + archWidth - 10,
          apexY + 12,
          startX + archWidth - 8,
          shoulderY,
        )
        ..lineTo(startX + archWidth - 8, baseY);

      canvas.drawPath(path, paint);
    }

    // Subtle latitude guide line across the frame.
    canvas.drawLine(
      Offset(0, size.height * 0.78),
      Offset(size.width, size.height * 0.78),
      paint..strokeWidth = 0.8,
    );
  }

  @override
  bool shouldRepaint(covariant _DeccanArchPatternPainter oldDelegate) =>
      oldDelegate.strokeColor != strokeColor;
}
