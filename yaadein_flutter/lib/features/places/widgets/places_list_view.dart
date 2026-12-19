import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../../core/app_constants.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_theme.dart';
import '../../../widgets/place_photo.dart';
import '../../../widgets/state_views.dart';
import '../../../widgets/tag_chip.dart';

class PlacesListView extends StatelessWidget {
  final List<PlaceSummary> places;
  final AppLanguage language;
  final ValueChanged<Place> onSelectPlace;
  final Future<void> Function() onRefresh;

  const PlacesListView({
    super.key,
    required this.places,
    required this.language,
    required this.onSelectPlace,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) {
      return const EmptyStateView(
        icon: Icons.travel_explore_rounded,
        title: 'No places match this tag',
        message: 'Try switching to All or picking a different category tag.',
      );
    }

    return RefreshIndicator(
      color: YaadeinColors.terracotta,
      onRefresh: onRefresh,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        itemCount: places.length,
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final item = places[index];
          final place = item.place;

          return Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => onSelectPlace(place),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      PlaceHeroImage(
                        place: place,
                        height: 152,
                      ),
                      Positioned(
                        left: 12,
                        bottom: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.near_me_rounded,
                                size: 12,
                                color: YaadeinColors.terracotta,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                formatDistance(item.distanceMeters),
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: YaadeinColors.ink,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        right: 12,
                        bottom: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: YaadeinColors.ink.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            AppStrings.storyCount(item.memoryCount, language),
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 8, 15, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PhotoCreditLine(place: place),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                AppStrings.placeName(place, language),
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 18,
                              color: YaadeinColors.terracotta,
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          place.areaLabel,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.placeDesc(place, language),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 11),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: place.tags
                              .map(
                                (tag) => TagChip(
                                  tag: tag,
                                  language: language,
                                  compact: true,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
