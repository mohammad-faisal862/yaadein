import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../core/app_strings.dart';
import '../core/app_theme.dart';

/// Compact segmented language switcher for `EN` / `HI` / `TE`.
class LanguageSwitcher extends StatelessWidget {
  final AppLanguage value;
  final ValueChanged<AppLanguage> onChanged;
  final bool darkSurface;

  const LanguageSwitcher({
    super.key,
    required this.value,
    required this.onChanged,
    this.darkSurface = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: darkSurface
            ? Colors.white.withValues(alpha: 0.14)
            : YaadeinColors.cardMuted,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: darkSurface
              ? Colors.white.withValues(alpha: 0.22)
              : YaadeinColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: AppLanguage.values.map((lang) {
          final selected = lang == value;
          return GestureDetector(
            onTap: () => onChanged(lang),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: selected
                    ? (darkSurface ? Colors.white : YaadeinColors.ink)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                AppStrings.languageShort(lang),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: selected
                      ? (darkSurface ? YaadeinColors.ink : Colors.white)
                      : (darkSurface
                          ? Colors.white.withValues(alpha: 0.84)
                          : YaadeinColors.inkMuted),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
