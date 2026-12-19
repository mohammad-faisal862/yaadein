import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../core/app_constants.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../providers/places_provider.dart';

/// Highlighted nearby prompt shown when the visitor is within 150 m of a place
/// matching one of their favourite tags. Tapping opens the place page.
class NearbyPromptBanner extends StatelessWidget {
  final NearbyPromptMatch match;
  final AppLanguage language;
  final VoidCallback onTap;

  const NearbyPromptBanner({
    super.key,
    required this.match,
    required this.language,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = colorForTag(match.matchedTag);
    final placeName = AppStrings.placeName(match.place, language);
    final promptText = AppStrings.famousForPrompt(match.matchedTag, language);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Material(
        color: YaadeinColors.brassSoft,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: accent.withValues(alpha: 0.45)),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    iconForTag(match.matchedTag),
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$placeName · ${formatDistance(match.distanceMeters)} away',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: accent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        promptText,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 15,
                  color: accent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
