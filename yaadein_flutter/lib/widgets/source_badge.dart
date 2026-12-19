import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../core/external_link.dart';

/// Displays a memory's real source attribution and opens its URL if present.
class SourceBadge extends StatelessWidget {
  final String sourceName;
  final String? sourceUrl;

  const SourceBadge({
    super.key,
    required this.sourceName,
    this.sourceUrl,
  });

  @override
  Widget build(BuildContext context) {
    final hasLink = sourceUrl != null && sourceUrl!.trim().isNotEmpty;

    return InkWell(
      onTap: hasLink ? () => launchExternalLink(context, sourceUrl) : null,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: YaadeinColors.brassSoft.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: YaadeinColors.brass.withValues(alpha: 0.35),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.menu_book_rounded,
              size: 13,
              color: YaadeinColors.ink,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                'Source: $sourceName',
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: YaadeinColors.ink,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (hasLink) ...[
              const SizedBox(width: 4),
              const Icon(
                Icons.open_in_new_rounded,
                size: 12,
                color: YaadeinColors.terracotta,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
