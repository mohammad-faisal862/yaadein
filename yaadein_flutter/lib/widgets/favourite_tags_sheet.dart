import 'package:flutter/material.dart';

import '../core/app_constants.dart';
import '../core/app_theme.dart';
import '../providers/session_provider.dart';

/// Quick-pick bottom sheet for choosing favourite tags (`historical`, `food`,
/// `nature`, `culture`, `fun`), persisted on the server profile.
Future<void> showFavouriteTagsSheet(
  BuildContext context, {
  required SessionProvider sessionProvider,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: YaadeinColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return ListenableBuilder(
        listenable: sessionProvider,
        builder: (context, _) {
          final favTags =
              sessionProvider.profile?.favouriteTags ?? const <String>[];

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Your Favourite Tags',
                          style: Theme.of(context).textTheme.headlineMedium,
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
                  const SizedBox(height: 4),
                  Text(
                    'Pick topics you love. When you are within 150 m of a matching place, Yaadein will surface a prompt.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: kMemoryHashtags.map((tag) {
                      final selected = favTags.contains(tag);
                      return FilterChip(
                        label: Text('#$tag'),
                        selected: selected,
                        selectedColor: YaadeinColors.terracotta,
                        backgroundColor: YaadeinColors.parchment,
                        checkmarkColor: Colors.white,
                        labelStyle: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: selected ? Colors.white : YaadeinColors.ink,
                        ),
                        side: BorderSide(
                          color: selected
                              ? YaadeinColors.terracotta
                              : YaadeinColors.border,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                        onSelected: (_) =>
                            sessionProvider.toggleFavouriteTag(tag),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: const Text('Done'),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
