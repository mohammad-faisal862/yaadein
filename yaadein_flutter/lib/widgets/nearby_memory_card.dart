import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../core/app_constants.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import 'memory_media_player.dart';
import 'source_badge.dart';

/// Card displaying a nearby sourced memory in the My Location feed and in the
/// blue-dot spot bottom sheet.
class NearbyMemoryCard extends StatelessWidget {
  final NearbyMemoryItem item;
  final AppLanguage language;
  final VoidCallback onOpenPlace;

  const NearbyMemoryCard({
    super.key,
    required this.item,
    required this.language,
    required this.onOpenPlace,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final view = item.memoryView;
    final memory = view.memory;
    final place = item.place;
    final hashtags = memory.hashtags ?? const <String>[];
    final mediaUrl = view.mediaUrl ?? view.photoUrl;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: author, place + distance, Sample badge.
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: onOpenPlace,
                    borderRadius: BorderRadius.circular(6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${AppStrings.placeName(place, language)} · ${formatDistance(item.distanceMeters)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            color: YaadeinColors.terracotta,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'by ${memory.authorLabel}',
                          style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
                if (memory.isSample)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: YaadeinColors.brassSoft,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: YaadeinColors.brass.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Text(
                      'Sample',
                      style: textTheme.labelSmall?.copyWith(
                        color: YaadeinColors.ink,
                        fontSize: 10,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(view.displayTitle, style: textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(view.displayBody, style: textTheme.bodyLarge),
            if (hashtags.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: hashtags
                    .map(
                      (tag) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: YaadeinColors.parchment,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: YaadeinColors.border),
                        ),
                        child: Text(
                          '#$tag',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: YaadeinColors.indigo,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
            if (mediaUrl != null &&
                mediaUrl.isNotEmpty &&
                view.mediaType != MemoryMediaType.text) ...[
              const SizedBox(height: 12),
              MemoryMediaPlayer(
                mediaType: view.mediaType,
                mediaUrl: mediaUrl,
              ),
            ],
            const SizedBox(height: 12),
            SourceBadge(
              sourceName: memory.sourceName,
              sourceUrl: memory.sourceUrl,
            ),
          ],
        ),
      ),
    );
  }
}
