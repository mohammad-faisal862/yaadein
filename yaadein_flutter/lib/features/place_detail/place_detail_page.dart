import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../core/app_constants.dart';
import '../../core/app_strings.dart';
import '../../core/app_theme.dart';
import '../../providers/location_provider.dart';
import '../../providers/places_provider.dart';
import '../../providers/session_provider.dart';
import '../../widgets/language_switcher.dart';
import '../../widgets/memory_media_player.dart';
import '../../widgets/place_photo.dart';
import '../../widgets/source_badge.dart';
import '../../widgets/state_views.dart';
import '../../widgets/tag_chip.dart';
import '../pin_memory/pin_memory_page.dart';
import '../then_now/then_now_slider_card.dart';
import 'widgets/ask_place_card.dart';

/// Place Page showing real sourced memories in the viewer's language,
/// falling back cleanly to the original text with its language label
/// whenever a translation is not stored.
class PlaceDetailPage extends StatefulWidget {
  final int placeId;
  final Place initialPlace;
  final SessionProvider sessionProvider;
  final PlacesProvider placesProvider;
  final LocationProvider locationProvider;

  const PlaceDetailPage({
    super.key,
    required this.placeId,
    required this.initialPlace,
    required this.sessionProvider,
    required this.placesProvider,
    required this.locationProvider,
  });

  @override
  State<PlaceDetailPage> createState() => _PlaceDetailPageState();
}

class _PlaceDetailPageState extends State<PlaceDetailPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.placesProvider.loadPlaceDetail(
        widget.placeId,
        widget.sessionProvider.language,
      );
    });
  }

  Future<void> _changeLanguage(AppLanguage lang) async {
    await widget.sessionProvider.setLanguage(lang);
    await widget.placesProvider.loadPlaceDetail(widget.placeId, lang);
  }

  Future<void> _openPinMemory() async {
    await Navigator.of(context).push<int>(
      MaterialPageRoute(
        builder: (_) => PinMemoryPage(
          sessionProvider: widget.sessionProvider,
          placesProvider: widget.placesProvider,
          locationProvider: widget.locationProvider,
          initialPlaceId: widget.placeId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.sessionProvider,
        widget.placesProvider,
      ]),
      builder: (context, _) {
        final lang = widget.sessionProvider.language;
        final detail = widget.placesProvider.activeDetail?.place.id ==
                widget.placeId
            ? widget.placesProvider.activeDetail
            : null;
        final place = detail?.place ?? widget.initialPlace;

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 220,
                pinned: true,
                automaticallyImplyLeading: false,
                backgroundColor: YaadeinColors.ink,
                foregroundColor: Colors.white,
                iconTheme: const IconThemeData(color: Colors.white),
                leadingWidth: 60,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 10, top: 6, bottom: 6),
                  child: Material(
                    color: YaadeinColors.ink.withValues(alpha: 0.62),
                    shape: CircleBorder(
                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.28),
                      ),
                    ),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.of(context).maybePop(),
                      child: const SizedBox(
                        width: 44,
                        height: 44,
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Center(
                      child: LanguageSwitcher(
                        value: lang,
                        onChanged: _changeLanguage,
                        darkSurface: true,
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      PlaceHeroImage(
                        place: place,
                        height: 240,
                        borderRadius: BorderRadius.zero,
                        showYearBadge: false,
                      ),
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (place.thenYearLabel != null &&
                                place.thenYearLabel!.trim().isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: YaadeinColors.brassSoft.withValues(
                                    alpha: 0.94,
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  place.thenYearLabel!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        color: YaadeinColors.ink,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ),
                            const SizedBox(height: 8),
                            Text(
                              place.areaLabel.toUpperCase(),
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.85),
                                    letterSpacing: 1.0,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppStrings.placeName(place, lang),
                              style: Theme.of(context).textTheme.displaySmall
                                  ?.copyWith(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PhotoCreditLine(place: place),
                      const SizedBox(height: 10),
                      Text(
                        AppStrings.placeDesc(place, lang),
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          ...place.tags.map(
                            (tag) => TagChip(
                              tag: tag,
                              language: lang,
                              compact: true,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: YaadeinColors.cardMuted,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: YaadeinColors.border),
                            ),
                            child: Text(
                              '${place.latitude.toStringAsFixed(4)}, ${place.longitude.toStringAsFixed(4)}',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      if (place.thenSourceName != null)
                        SourceBadge(
                          sourceName: place.thenSourceName!,
                          sourceUrl: place.thenSourceUrl,
                        ),
                      const SizedBox(height: 22),

                      // Action bar.
                      FilledButton.icon(
                        onPressed: _openPinMemory,
                        style: FilledButton.styleFrom(
                          backgroundColor: YaadeinColors.terracotta,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(
                          Icons.add_location_alt_rounded,
                          size: 16,
                        ),
                        label: const Text('Pin a Memory'),
                      ),
                      const SizedBox(height: 18),

                      ThenNowSliderCard(place: place),
                      const SizedBox(height: 18),

                      AskPlaceCard(
                        placeId: widget.placeId,
                        language: lang,
                        onPinMemory: _openPinMemory,
                      ),
                      const SizedBox(height: 24),

                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppStrings.memoriesHeading(lang),
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ),
                          if (detail != null)
                            Text(
                              AppStrings.storyCount(detail.memoryCount, lang),
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      if (widget.placesProvider.isLoadingDetail &&
                          detail == null)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 32),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: YaadeinColors.terracotta,
                            ),
                          ),
                        )
                      else if (widget.placesProvider.detailError != null)
                        ErrorStateView(
                          message: widget.placesProvider.detailError!,
                          onRetry: () => widget.placesProvider.loadPlaceDetail(
                            widget.placeId,
                            lang,
                          ),
                        )
                      else if (detail == null || detail.memories.isEmpty)
                        const EmptyStateView(
                          icon: Icons.menu_book_outlined,
                          title: 'No sourced memories yet',
                          message:
                              'Be the first to pin a sourced story for this place in the next step.',
                        )
                      else
                        ...detail.memories.map(
                          (view) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: _MemoryCard(
                              view: view,
                              viewerLanguage: lang,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MemoryCard extends StatelessWidget {
  final MemoryView view;
  final AppLanguage viewerLanguage;

  const _MemoryCard({
    required this.view,
    required this.viewerLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final memory = view.memory;
    final accent = colorForTag(view.primaryTag);
    final showingOriginalFallback =
        !view.isTranslated && memory.originalLanguage != viewerLanguage;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    AppStrings.categoryLabel(memory.category),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: showingOriginalFallback
                        ? YaadeinColors.brassSoft
                        : YaadeinColors.cardMuted,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: showingOriginalFallback
                          ? YaadeinColors.brass.withValues(alpha: 0.45)
                          : YaadeinColors.border,
                    ),
                  ),
                  child: Text(
                    view.isTranslated
                        ? AppStrings.translatedLabel(view.displayLanguage)
                        : AppStrings.originalLanguageNotice(
                            memory.originalLanguage,
                          ),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: YaadeinColors.ink,
                      fontSize: 10,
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
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: YaadeinColors.ink,
                        fontSize: 10,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              view.displayTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              view.displayBody,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if ((view.mediaUrl ?? view.photoUrl) != null &&
                (view.mediaUrl ?? view.photoUrl)!.isNotEmpty &&
                view.mediaType != MemoryMediaType.text) ...[
              const SizedBox(height: 12),
              MemoryMediaPlayer(
                mediaType: view.mediaType,
                mediaUrl: (view.mediaUrl ?? view.photoUrl)!,
              ),
            ],
            const SizedBox(height: 12),
            SourceBadge(
              sourceName: memory.sourceName,
              sourceUrl: memory.sourceUrl,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.verified_user_outlined,
                  size: 13,
                  color: YaadeinColors.inkMuted,
                ),
                const SizedBox(width: 5),
                Text(
                  '${memory.authorLabel} · ${AppStrings.permissionLabel(memory.permission)}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
