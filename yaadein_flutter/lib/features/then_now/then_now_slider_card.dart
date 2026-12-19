import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../../client.dart';
import '../../../core/app_theme.dart';
import '../../../core/external_link.dart';
import 'camera_overlay_page.dart';

/// Before/After draggable slider on the Place Page comparing a historic "Then"
/// Wikimedia Commons photo with the latest uploaded (or bundled) "Now" photo.
class ThenNowSliderCard extends StatefulWidget {
  final Place place;

  const ThenNowSliderCard({super.key, required this.place});

  @override
  State<ThenNowSliderCard> createState() => _ThenNowSliderCardState();
}

class _ThenNowSliderCardState extends State<ThenNowSliderCard> {
  ThenNowView? _view;
  bool _isLoading = true;
  String? _error;
  double _splitFraction = 0.5;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final placeId = widget.place.id;
    if (placeId == null) {
      setState(() {
        _isLoading = false;
        _view = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final result = await client.thenNow.getThenNow(placeId);
      if (!mounted) return;
      setState(() => _view = result);
    } catch (e) {
      debugPrint('getThenNow failed: $e');
      if (!mounted) return;
      setState(() => _error = 'Could not load Then & Now comparison.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _openCameraOverlay() async {
    final view = _view;
    final placeId = widget.place.id;
    if (view == null || placeId == null) return;

    final updated = await Navigator.of(context).push<ThenNowView>(
      MaterialPageRoute(
        builder: (_) => CameraOverlayPage(
          placeId: placeId,
          placeName: widget.place.nameEn,
          thenImageAsset: view.photo.thenImage,
          thenYearLabel: view.photo.thenYearLabel,
        ),
      ),
    );

    if (updated != null && mounted) {
      setState(() => _view = updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.compare_rounded,
                  size: 18,
                  color: YaadeinColors.terracotta,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('Then & Now', style: textTheme.titleLarge),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: CircularProgressIndicator(
                    color: YaadeinColors.terracotta,
                    strokeWidth: 2.5,
                  ),
                ),
              )
            else if (_error != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _error!,
                    style: const TextStyle(
                      color: YaadeinColors.terracottaDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _load,
                    icon: const Icon(Icons.refresh_rounded, size: 16),
                    label: const Text('Retry'),
                  ),
                ],
              )
            else if (_view == null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: YaadeinColors.parchment,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: YaadeinColors.border),
                ),
                child: Text(
                  'No historic "Then" photo is available for this place yet.',
                  style: textTheme.bodyMedium,
                ),
              )
            else
              _buildSliderBody(context, _view!),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderBody(BuildContext context, ThenNowView view) {
    final photo = view.photo;
    final hasUploadedNow =
        view.nowPhotoUrl != null && view.nowPhotoUrl!.trim().isNotEmpty;
    final hasBundledNow =
        widget.place.photoAssetPath != null &&
        widget.place.photoAssetPath!.trim().isNotEmpty;

    Widget nowImage;
    if (hasUploadedNow) {
      nowImage = Image.network(
        view.nowPhotoUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => hasBundledNow
            ? Image.asset(widget.place.photoAssetPath!, fit: BoxFit.cover)
            : Container(color: YaadeinColors.cardMuted),
      );
    } else if (hasBundledNow) {
      nowImage = Image.asset(widget.place.photoAssetPath!, fit: BoxFit.cover);
    } else {
      nowImage = Container(
        color: YaadeinColors.cardMuted,
        alignment: Alignment.center,
        child: const Text('No Now photo yet'),
      );
    }

    final thenImage = Image.asset(photo.thenImage, fit: BoxFit.cover);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            const height = 220.0;
            final dividerX = (width * _splitFraction).clamp(24.0, width - 24.0);

            return GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  _splitFraction = ((details.localPosition.dx) / width).clamp(
                    0.05,
                    0.95,
                  );
                });
              },
              onTapDown: (details) {
                setState(() {
                  _splitFraction = ((details.localPosition.dx) / width).clamp(
                    0.05,
                    0.95,
                  );
                });
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  width: width,
                  height: height,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Full "Now" image underneath.
                      nowImage,
                      // Clipped "Then" image on the left of the divider.
                      ClipRect(
                        clipper: _LeftSplitClipper(splitX: dividerX),
                        child: thenImage,
                      ),
                      // Labels.
                      Positioned(
                        top: 10,
                        left: 10,
                        child: _OverlayLabel(
                          text: 'Then - ${photo.thenYearLabel}',
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: _OverlayLabel(
                          text: hasUploadedNow &&
                                  photo.nowAuthorNickname != null
                              ? 'Now · ${photo.nowAuthorNickname}'
                              : 'Now',
                        ),
                      ),
                      // Draggable vertical divider + handle.
                      Positioned(
                        left: dividerX - 1.5,
                        top: 0,
                        bottom: 0,
                        child: Container(
                          width: 3,
                          color: Colors.white.withValues(alpha: 0.92),
                        ),
                      ),
                      Positioned(
                        left: dividerX - 18,
                        top: height / 2 - 18,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: YaadeinColors.terracotta,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2.5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.swap_horiz_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 10),

        // Tappable credit lines.
        InkWell(
          onTap: () => launchExternalLink(context, photo.thenSourceUrl),
          borderRadius: BorderRadius.circular(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.history_edu_rounded,
                size: 13,
                color: YaadeinColors.inkMuted,
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  'Then (${photo.thenYearLabel}): ${photo.thenAuthor}, ${photo.thenLicence}',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 11.5,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.open_in_new_rounded,
                size: 11,
                color: YaadeinColors.terracotta,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        if (hasUploadedNow && photo.nowAuthorNickname != null)
          Text(
            'Now: captured by ${photo.nowAuthorNickname}',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontSize: 11.5),
          )
        else if (widget.place.photoAuthor != null)
          InkWell(
            onTap: () =>
                launchExternalLink(context, widget.place.photoSourceUrl),
            borderRadius: BorderRadius.circular(4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.photo_camera_outlined,
                  size: 13,
                  color: YaadeinColors.inkMuted,
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    'Now: ${widget.place.photoAuthor}, ${widget.place.photoLicense ?? ''}',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 11.5,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),

        ElevatedButton.icon(
          onPressed: _openCameraOverlay,
          icon: const Icon(Icons.camera_alt_outlined, size: 18),
          label: const Text('Camera Overlay · Capture Now'),
        ),
      ],
    );
  }
}

class _LeftSplitClipper extends CustomClipper<Rect> {
  final double splitX;

  _LeftSplitClipper({required this.splitX});

  @override
  Rect getClip(Size size) => Rect.fromLTWH(0, 0, splitX, size.height);

  @override
  bool shouldReclip(covariant _LeftSplitClipper oldClipper) =>
      oldClipper.splitX != splitX;
}

class _OverlayLabel extends StatelessWidget {
  final String text;

  const _OverlayLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: YaadeinColors.ink.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
