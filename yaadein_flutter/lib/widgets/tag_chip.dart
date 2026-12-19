import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../core/app_constants.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';

/// Mineral-pigment tag pill for the 5 canonical tags (`historical`, `food`,
/// `nature`, `culture`, `fun`).
class TagChip extends StatelessWidget {
  final String tag;
  final AppLanguage language;
  final bool selected;
  final bool compact;
  final VoidCallback? onTap;

  const TagChip({
    super.key,
    required this.tag,
    required this.language,
    this.selected = false,
    this.compact = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = colorForTag(tag);
    final label = AppStrings.tagLabel(tag, language);

    final chip = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 11,
        vertical: compact ? 4 : 7,
      ),
      decoration: BoxDecoration(
        color: selected ? accent : accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: selected ? accent : accent.withValues(alpha: 0.28),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            iconForTag(tag),
            size: compact ? 11 : 14,
            color: selected ? Colors.white : accent,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: compact ? 11 : 12.5,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : YaadeinColors.ink,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return chip;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: chip,
    );
  }
}
