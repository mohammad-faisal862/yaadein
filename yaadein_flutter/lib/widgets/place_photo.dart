import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../core/app_theme.dart';
import '../core/external_link.dart';
import 'demo_image_banner.dart';

/// Displays a place's bundled Wikimedia Commons photo (or network URL),
/// falling back to [DemoImageBanner] stamped "DEMO IMAGE" when unavailable.
class PlaceHeroImage extends StatelessWidget {
  final Place place;
  final double height;
  final BorderRadius borderRadius;
  final bool showYearBadge;
  final bool darkenBottom;

  const PlaceHeroImage({
    super.key,
    required this.place,
    this.height = 148,
    this.borderRadius = const BorderRadius.vertical(top: Radius.circular(18)),
    this.showYearBadge = true,
    this.darkenBottom = true,
  });

  @override
  Widget build(BuildContext context) {
    final primaryTag = place.tags.isNotEmpty ? place.tags.first : 'historical';
    final assetPath = place.photoAssetPath;
    final netUrl = place.nowImageUrl;

    Widget fallback() => DemoImageBanner(
      primaryTag: primaryTag,
      yearLabel: showYearBadge ? place.thenYearLabel : null,
      height: height,
      showDemoBadge: true,
      borderRadius: borderRadius,
    );

    Widget? photo;
    if (assetPath != null && assetPath.trim().isNotEmpty) {
      photo = Image.asset(
        assetPath,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback(),
      );
    } else if (netUrl != null && netUrl.trim().isNotEmpty) {
      photo = Image.network(
        netUrl,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback(),
      );
    }

    if (photo == null) return fallback();

    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            photo,
            if (darkenBottom)
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.24),
                      Colors.black.withValues(alpha: 0.08),
                      Colors.black.withValues(alpha: 0.56),
                    ],
                  ),
                ),
              ),
            if (showYearBadge &&
                place.thenYearLabel != null &&
                place.thenYearLabel!.trim().isNotEmpty)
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
                    place.thenYearLabel!,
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

/// Small linked attribution line rendered underneath a place photo:
/// `Photo: <author>, <licence>`.
class PhotoCreditLine extends StatelessWidget {
  final Place place;

  const PhotoCreditLine({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    final author = place.photoAuthor?.trim();
    final license = place.photoLicense?.trim();
    if (author == null ||
        author.isEmpty ||
        license == null ||
        license.isEmpty) {
      return const SizedBox.shrink();
    }

    final hasUrl =
        place.photoSourceUrl != null && place.photoSourceUrl!.trim().isNotEmpty;

    return InkWell(
      onTap: hasUrl
          ? () => launchExternalLink(context, place.photoSourceUrl)
          : null,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.photo_camera_outlined,
              size: 11,
              color: YaadeinColors.inkMuted,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                'Photo: $author, $license',
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 11,
                  color: YaadeinColors.inkMuted,
                  decoration:
                      hasUrl ? TextDecoration.underline : TextDecoration.none,
                  decorationColor: YaadeinColors.inkMuted,
                ),
              ),
            ),
            if (hasUrl) ...[
              const SizedBox(width: 3),
              const Icon(
                Icons.open_in_new_rounded,
                size: 10,
                color: YaadeinColors.inkMuted,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
