import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../core/app_theme.dart';

/// Renders photo, audio, or video playback controls on Place Page memory cards,
/// including loading and error states.
class MemoryMediaPlayer extends StatelessWidget {
  final MemoryMediaType mediaType;
  final String mediaUrl;

  const MemoryMediaPlayer({
    super.key,
    required this.mediaType,
    required this.mediaUrl,
  });

  @override
  Widget build(BuildContext context) {
    switch (mediaType) {
      case MemoryMediaType.photo:
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            mediaUrl,
            height: 185,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                height: 185,
                color: YaadeinColors.cardMuted,
                alignment: Alignment.center,
                child: const CircularProgressIndicator(
                  color: YaadeinColors.terracotta,
                  strokeWidth: 2.2,
                ),
              );
            },
            errorBuilder: (_, _, _) => Container(
              height: 84,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: YaadeinColors.cardMuted,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Could not load photo'),
            ),
          ),
        );
      case MemoryMediaType.audio:
        return _AudioPlayerBox(url: mediaUrl);
      case MemoryMediaType.video:
        return _VideoPlayerBox(url: mediaUrl);
      case MemoryMediaType.text:
        return const SizedBox.shrink();
    }
  }
}

class _AudioPlayerBox extends StatefulWidget {
  final String url;

  const _AudioPlayerBox({required this.url});

  @override
  State<_AudioPlayerBox> createState() => _AudioPlayerBoxState();
}

class _AudioPlayerBoxState extends State<_AudioPlayerBox> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;
  bool _isLoading = false;
  String? _error;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _player.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        _isPlaying = state == PlayerState.playing;
        if (state == PlayerState.completed) {
          _position = Duration.zero;
        }
      });
    });
    _player.onDurationChanged.listen((d) {
      if (mounted) setState(() => _duration = d);
    });
    _player.onPositionChanged.listen((p) {
      if (mounted) setState(() => _position = p);
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    setState(() => _error = null);
    try {
      if (_isPlaying) {
        await _player.pause();
      } else {
        setState(() => _isLoading = true);
        await _player.play(UrlSource(widget.url));
        if (mounted) setState(() => _isLoading = false);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = 'Audio playback failed.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: YaadeinColors.parchment,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: YaadeinColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton.filled(
                onPressed: _isLoading ? null : _toggle,
                style: IconButton.styleFrom(
                  backgroundColor: YaadeinColors.terracotta,
                  foregroundColor: Colors.white,
                ),
                icon: _isLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(
                        _isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Audio memory',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${_fmt(_position)} / ${_fmt(_duration)}',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                _error!,
                style: const TextStyle(
                  color: YaadeinColors.terracottaDark,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

class _VideoPlayerBox extends StatefulWidget {
  final String url;

  const _VideoPlayerBox({required this.url});

  @override
  State<_VideoPlayerBox> createState() => _VideoPlayerBoxState();
}

class _VideoPlayerBoxState extends State<_VideoPlayerBox> {
  VideoPlayerController? _controller;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final ctrl = VideoPlayerController.networkUrl(Uri.parse(widget.url));
      await ctrl.initialize();
      ctrl.addListener(() {
        if (mounted) setState(() {});
      });
      if (!mounted) {
        await ctrl.dispose();
        return;
      }
      setState(() {
        _controller = ctrl;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = 'Could not load video.';
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Container(
        height: 185,
        decoration: BoxDecoration(
          color: YaadeinColors.ink.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: const CircularProgressIndicator(
          color: YaadeinColors.terracotta,
          strokeWidth: 2.2,
        ),
      );
    }

    if (_error != null || _controller == null) {
      return Container(
        height: 110,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: YaadeinColors.cardMuted,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _error ?? 'Video unavailable.',
                style: const TextStyle(color: YaadeinColors.terracottaDark),
              ),
            ),
            TextButton(onPressed: _init, child: const Text('Retry')),
          ],
        ),
      );
    }

    final ctrl = _controller!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: ctrl.value.aspectRatio > 0
                ? ctrl.value.aspectRatio
                : 16 / 9,
            child: VideoPlayer(ctrl),
          ),
          IconButton.filled(
            onPressed: () {
              ctrl.value.isPlaying ? ctrl.pause() : ctrl.play();
            },
            style: IconButton.styleFrom(
              backgroundColor: YaadeinColors.ink.withValues(alpha: 0.65),
              foregroundColor: Colors.white,
            ),
            icon: Icon(
              ctrl.value.isPlaying
                  ? Icons.pause_rounded
                  : Icons.play_arrow_rounded,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}
