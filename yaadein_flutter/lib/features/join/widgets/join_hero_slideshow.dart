import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/app_theme.dart';
import '../../../core/external_link.dart';

class HeroSlide {
  final String assetPath;
  final String placeLabel;
  final String author;
  final String licence;
  final String commonsUrl;

  const HeroSlide({
    required this.assetPath,
    required this.placeLabel,
    required this.author,
    required this.licence,
    required this.commonsUrl,
  });
}

const List<HeroSlide> kJoinHeroSlides = <HeroSlide>[
  HeroSlide(
    assetPath: 'assets/places/charminar.jpg',
    placeLabel: 'Charminar, Hyderabad',
    author: 'Gopikrishna Narla',
    licence: 'CC BY-SA 3.0',
    commonsUrl:
        'https://commons.wikimedia.org/wiki/File:Charminar-Pride_of_Hyderabad.jpg',
  ),
  HeroSlide(
    assetPath: 'assets/places/golconda.jpg',
    placeLabel: 'Golconda Fort, Hyderabad',
    author: 'iMahesh',
    licence: 'CC BY-SA 4.0',
    commonsUrl:
        'https://commons.wikimedia.org/wiki/File:Golconda_Fort_and_Hyderabad_city.jpg',
  ),
  HeroSlide(
    assetPath: 'assets/hero/taj_mahal.jpg',
    placeLabel: 'Taj Mahal, Agra',
    author: 'Dhirad / J. A. Knudsen',
    licence: 'CC BY-SA 3.0',
    commonsUrl:
        'https://commons.wikimedia.org/wiki/File:Taj_Mahal_in_March_2004.jpg',
  ),
  HeroSlide(
    assetPath: 'assets/hero/hawa_mahal.jpg',
    placeLabel: 'Hawa Mahal, Jaipur',
    author: 'Chainwit.',
    licence: 'CC BY-SA 4.0',
    commonsUrl:
        'https://commons.wikimedia.org/wiki/File:East_facade_Hawa_Mahal_Jaipur_from_ground_level_(July_2022)_-_img_01.jpg',
  ),
  HeroSlide(
    assetPath: 'assets/hero/gateway_of_india.jpg',
    placeLabel: 'Gateway of India, Mumbai',
    author: 'Bernard Gagnon',
    licence: 'CC BY-SA 4.0',
    commonsUrl:
        'https://commons.wikimedia.org/wiki/File:Gateway_of_India_-_turret.jpg',
  ),
  HeroSlide(
    assetPath: 'assets/hero/india_gate.jpg',
    placeLabel: 'India Gate, New Delhi',
    author: 'Yann',
    licence: 'CC BY-SA 3.0',
    commonsUrl:
        'https://commons.wikimedia.org/wiki/File:India_Gate,_New_Delhi.jpg',
  ),
  HeroSlide(
    assetPath: 'assets/hero/qutub_minar.jpg',
    placeLabel: 'Qutub Minar, Delhi',
    author: 'Slyronit',
    licence: 'CC BY-SA 4.0',
    commonsUrl:
        'https://commons.wikimedia.org/wiki/File:Qutub_Minar,_Delhi_3.jpg',
  ),
  HeroSlide(
    assetPath: 'assets/hero/hampi.jpg',
    placeLabel: 'Virupaksha Temple, Hampi',
    author: 'Ingo Mehling',
    licence: 'CC BY-SA 4.0',
    commonsUrl:
        'https://commons.wikimedia.org/wiki/File:Hampi_-_Hemakuta_Hill,_Virupaksha_Temple.jpg',
  ),
];

/// Auto-rotating 4-second cross-fade slideshow of licensed Indian landmark
/// photos, starting on a random slide each time the Join screen opens.
class JoinHeroSlideshow extends StatefulWidget {
  const JoinHeroSlideshow({super.key});

  @override
  State<JoinHeroSlideshow> createState() => _JoinHeroSlideshowState();
}

class _JoinHeroSlideshowState extends State<JoinHeroSlideshow> {
  late int _index;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _index = math.Random().nextInt(kJoinHeroSlides.length);
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted) return;
      setState(() {
        _index = (_index + 1) % kJoinHeroSlides.length;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final slide = kJoinHeroSlides[_index];

    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(24)),
      child: SizedBox(
        height: 220,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 700),
              child: Image.asset(
                slide.assetPath,
                key: ValueKey(slide.assetPath),
                fit: BoxFit.cover,
                width: double.infinity,
                height: 220,
              ),
            ),
            // Dark scrim so title, tagline, and credits stay legible.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.42),
                    Colors.black.withValues(alpha: 0.16),
                    Colors.black.withValues(alpha: 0.78),
                  ],
                ),
              ),
            ),
            // Tappable credit line in top-right corner.
            Positioned(
              top: 12,
              right: 12,
              left: 12,
              child: Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => launchExternalLink(context, slide.commonsUrl),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: YaadeinColors.ink.withValues(alpha: 0.68),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            '${slide.placeLabel} · ${slide.author}, ${slide.licence}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.open_in_new_rounded,
                          size: 10,
                          color: Colors.white70,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Title, tagline & dot indicators at the bottom.
            Positioned(
              left: 18,
              right: 18,
              bottom: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Yaadein',
                    style: textTheme.displayLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 40,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          'Hidden in Plain Sight · Sourced stories in your language',
                          style: textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.92),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(kJoinHeroSlides.length, (i) {
                          final active = i == _index;
                          return GestureDetector(
                            onTap: () => setState(() => _index = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              margin: const EdgeInsets.only(left: 4),
                              width: active ? 14 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: active
                                    ? Colors.white
                                    : Colors.white.withValues(alpha: 0.45),
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
