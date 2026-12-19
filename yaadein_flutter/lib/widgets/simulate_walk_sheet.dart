import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../core/app_constants.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';

/// Lets the user pick a place and simulate walking toward it so nearby prompts
/// (< 150 m) can be demoed anywhere.
Future<Place?> showSimulateWalkSheet(
  BuildContext context, {
  required List<PlaceSummary> places,
  required AppLanguage language,
}) {
  return showModalBottomSheet<Place>(
    context: context,
    backgroundColor: YaadeinColors.card,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Simulate Walking',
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
                'Pick a destination. Your blue dot starts ~315 m away and walks closer so you can test the 150 m nearby prompt.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 340),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: places.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = places[index];
                    final place = item.place;
                    return InkWell(
                      onTap: () => Navigator.of(sheetContext).pop(place),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: YaadeinColors.parchment,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: YaadeinColors.border),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.directions_walk_rounded,
                              color: YaadeinColors.terracotta,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppStrings.placeName(place, language),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium,
                                  ),
                                  Text(
                                    place.tags.join(' · '),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              formatDistance(item.distanceMeters),
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
