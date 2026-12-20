import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:record/record.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../../core/app_theme.dart';

class PickedMemoryMedia {
  final MemoryMediaType type;
  final Uint8List bytes;
  final String extension;
  final String fileName;
  final int? durationSeconds;

  const PickedMemoryMedia({
    required this.type,
    required this.bytes,
    required this.extension,
    required this.fileName,
    this.durationSeconds,
  });
}

/// Media attachment picker/recorder for Pin a Memory (max 1 attachment:
/// Photo <= 5 MB, Audio <= 10 MB / 3 min, Video <= 30 MB / 60s).
class PinMediaSection extends StatefulWidget {
  final PickedMemoryMedia? attachment;
  final bool enabled;
  final ValueChanged<PickedMemoryMedia?> onChanged;
  final ValueChanged<String> onError;

  const PinMediaSection({
    super.key,
    required this.attachment,
    required this.enabled,
    required this.onChanged,
    required this.onError,
  });

  @override
  State<PinMediaSection> createState() => _PinMediaSectionState();
}

class _PinMediaSectionState extends State<PinMediaSection> {
  final ImagePicker _imagePicker = ImagePicker();
  final AudioRecorder _audioRecorder = AudioRecorder();

  bool _isRecordingAudio = false;
  int _recordedSeconds = 0;
  Timer? _recordTimer;

  static const int _maxPhotoBytes = 5 * 1024 * 1024;
  static const int _maxAudioBytes = 10 * 1024 * 1024;
  static const int _maxVideoBytes = 30 * 1024 * 1024;
  static const int _maxAudioSeconds = 180;

  static const Set<String> _photoExts = {'jpg', 'jpeg', 'png', 'webp'};
  static const Set<String> _audioExts = {'m4a', 'mp3', 'aac', 'wav', 'ogg'};
  static const Set<String> _videoExts = {'mp4', 'webm', 'mov'};

  @override
  void dispose() {
    _recordTimer?.cancel();
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<bool> _confirmPermissionReason({
    required String title,
    required String reason,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YaadeinColors.card,
        title: Text(title),
        content: Text(reason),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YaadeinColors.terracotta,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    return result == true;
  }

  Future<void> _handlePhotoTap() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: YaadeinColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('Take photo with camera'),
                onTap: () => Navigator.of(ctx).pop(ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Choose photo from gallery / files'),
                onTap: () => Navigator.of(ctx).pop(ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
    if (source == null || !mounted) return;

    if (source == ImageSource.camera) {
      final ok = await _confirmPermissionReason(
        title: 'Camera permission',
        reason:
            'Yaadein needs camera access only while you take a photo for this memory.',
      );
      if (!ok || !mounted) return;
    }

    try {
      final picked = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1800,
        imageQuality: 85,
      );
      if (picked == null) return;

      final bytes = await picked.readAsBytes();
      final ext = _ext(picked.name);
      if (!_photoExts.contains(ext)) {
        widget.onError('Only JPG, PNG, or WebP photos are allowed.');
        return;
      }
      if (bytes.isEmpty || bytes.lengthInBytes > _maxPhotoBytes) {
        widget.onError('Photo is too large (max 5 MB).');
        return;
      }

      widget.onChanged(
        PickedMemoryMedia(
          type: MemoryMediaType.photo,
          bytes: bytes,
          extension: ext,
          fileName: picked.name,
        ),
      );
    } catch (e) {
      widget.onError('Could not load photo: $e');
    }
  }

  Future<void> _handleAudioTap() async {
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: YaadeinColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.mic_none_rounded),
                title: const Text('Record voice note (max 3 min)'),
                onTap: () => Navigator.of(ctx).pop('record'),
              ),
              ListTile(
                leading: const Icon(Icons.audio_file_outlined),
                title: const Text('Choose audio file (m4a, mp3, wav, ogg)'),
                onTap: () => Navigator.of(ctx).pop('pick'),
              ),
            ],
          ),
        ),
      ),
    );
    if (action == null || !mounted) return;

    if (action == 'pick') {
      await _pickAudioFile();
      return;
    }

    final ok = await _confirmPermissionReason(
      title: 'Microphone permission',
      reason:
          'Yaadein needs microphone access only while recording your audio memory (up to 3 minutes).',
    );
    if (!ok || !mounted) return;

    await _startAudioRecording();
  }

  Future<void> _startAudioRecording() async {
    try {
      final hasPermission = await _audioRecorder.hasPermission();
      if (!hasPermission) {
        widget.onError(
          'Microphone permission denied. You can choose an audio file instead.',
        );
        return;
      }

      const config = RecordConfig(encoder: AudioEncoder.aacLc);
      await _audioRecorder.start(config, path: 'yaadein_note.m4a');

      setState(() {
        _isRecordingAudio = true;
        _recordedSeconds = 0;
      });

      _recordTimer?.cancel();
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _recordedSeconds++);
        if (_recordedSeconds >= _maxAudioSeconds) {
          _stopAudioRecording();
        }
      });
    } catch (e) {
      debugPrint('Audio recording unavailable: $e');
      if (!mounted) return;
      widget.onError(
        'Audio recording is unavailable here. Choose an audio file instead.',
      );
      await _pickAudioFile();
    }
  }

  Future<void> _stopAudioRecording() async {
    _recordTimer?.cancel();
    _recordTimer = null;
    try {
      final pathOrUrl = await _audioRecorder.stop();
      final duration = _recordedSeconds.clamp(1, _maxAudioSeconds);
      setState(() => _isRecordingAudio = false);
      if (pathOrUrl == null || pathOrUrl.isEmpty) return;

      final xfile = XFile(pathOrUrl);
      final bytes = await xfile.readAsBytes();
      if (bytes.isEmpty || bytes.lengthInBytes > _maxAudioBytes) {
        widget.onError('Recorded audio exceeds the 10 MB limit.');
        return;
      }

      widget.onChanged(
        PickedMemoryMedia(
          type: MemoryMediaType.audio,
          bytes: bytes,
          extension: kIsWeb ? 'webm' : 'm4a',
          fileName: kIsWeb ? 'voice_note.webm' : 'voice_note.m4a',
          durationSeconds: duration,
        ),
      );
    } catch (e) {
      setState(() => _isRecordingAudio = false);
      widget.onError('Could not finish recording; try choosing an audio file.');
    }
  }

  Future<void> _pickAudioFile() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: _audioExts.toList(),
      );
      if (files.isEmpty) return;

      final file = files.first;
      final bytes = await file.readAsBytes();
      final ext = _ext(file.name);
      if (!_audioExts.contains(ext)) {
        widget.onError(
          'Unsupported audio format. Allowed: ${_audioExts.join(', ')}.',
        );
        return;
      }
      if (bytes.isEmpty || bytes.lengthInBytes > _maxAudioBytes) {
        widget.onError('Audio file is too large (max 10 MB).');
        return;
      }

      widget.onChanged(
        PickedMemoryMedia(
          type: MemoryMediaType.audio,
          bytes: bytes,
          extension: ext,
          fileName: file.name,
        ),
      );
    } catch (e) {
      widget.onError('Could not pick audio file: $e');
    }
  }

  Future<void> _handleVideoTap() async {
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: YaadeinColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.videocam_outlined),
                title: const Text('Record video (max 60s)'),
                onTap: () => Navigator.of(ctx).pop('camera'),
              ),
              ListTile(
                leading: const Icon(Icons.video_library_outlined),
                title: const Text('Choose video file (mp4, webm, mov)'),
                onTap: () => Navigator.of(ctx).pop('file'),
              ),
            ],
          ),
        ),
      ),
    );
    if (action == null || !mounted) return;

    if (action == 'camera') {
      final ok = await _confirmPermissionReason(
        title: 'Camera & mic permission',
        reason:
            'Yaadein needs camera and mic access only while recording a short clip (up to 60 seconds).',
      );
      if (!ok || !mounted) return;

      try {
        final picked = await _imagePicker.pickVideo(
          source: ImageSource.camera,
          maxDuration: const Duration(seconds: 60),
        );
        if (picked == null) return;
        await _acceptVideoXFile(picked);
      } catch (e) {
        widget.onError(
          'Video recording unavailable here. Try choosing a video file instead.',
        );
      }
      return;
    }

    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: _videoExts.toList(),
      );
      if (files.isEmpty) return;

      final file = files.first;
      final bytes = await file.readAsBytes();
      final ext = _ext(file.name);
      if (!_videoExts.contains(ext)) {
        widget.onError(
          'Unsupported video format. Allowed: ${_videoExts.join(', ')}.',
        );
        return;
      }
      if (bytes.isEmpty || bytes.lengthInBytes > _maxVideoBytes) {
        widget.onError('Video file is too large (max 30 MB).');
        return;
      }

      widget.onChanged(
        PickedMemoryMedia(
          type: MemoryMediaType.video,
          bytes: bytes,
          extension: ext,
          fileName: file.name,
        ),
      );
    } catch (e) {
      widget.onError('Could not pick video: $e');
    }
  }

  Future<void> _acceptVideoXFile(XFile picked) async {
    final bytes = await picked.readAsBytes();
    final ext = _ext(picked.name);
    if (!_videoExts.contains(ext)) {
      widget.onError(
        'Unsupported video format. Allowed: ${_videoExts.join(', ')}.',
      );
      return;
    }
    if (bytes.isEmpty || bytes.lengthInBytes > _maxVideoBytes) {
      widget.onError('Video file is too large (max 30 MB).');
      return;
    }
    widget.onChanged(
      PickedMemoryMedia(
        type: MemoryMediaType.video,
        bytes: bytes,
        extension: ext,
        fileName: picked.name,
      ),
    );
  }

  String _ext(String name) {
    final dot = name.lastIndexOf('.');
    if (dot == -1 || dot == name.length - 1) return '';
    return name.substring(dot + 1).toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final current = widget.attachment;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'OPTIONAL MEDIA (1 ATTACHMENT: PHOTO 5MB · AUDIO 10MB/3M · VIDEO 30MB/60S)',
          style: textTheme.labelSmall,
        ),
        const SizedBox(height: 8),

        if (_isRecordingAudio)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: YaadeinColors.terracotta.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: YaadeinColors.terracotta),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.graphic_eq_rounded,
                  color: YaadeinColors.terracotta,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Recording audio... ${_recordedSeconds}s / 180s',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: YaadeinColors.ink,
                    ),
                  ),
                ),
                FilledButton(
                  onPressed: _stopAudioRecording,
                  style: FilledButton.styleFrom(
                    backgroundColor: YaadeinColors.terracotta,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Stop'),
                ),
              ],
            ),
          )
        else if (current != null)
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: YaadeinColors.card,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: YaadeinColors.border),
            ),
            child: Row(
              children: [
                if (current.type == MemoryMediaType.photo)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.memory(
                      current.bytes,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: YaadeinColors.terracotta.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      current.type == MemoryMediaType.audio
                          ? Icons.audiotrack_rounded
                          : Icons.videocam_rounded,
                      color: YaadeinColors.terracotta,
                    ),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        current.fileName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${current.type.name.toUpperCase()} · ${(current.bytes.lengthInBytes / (1024 * 1024)).toStringAsFixed(2)} MB · ${current.extension.toUpperCase()}',
                        style: textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Remove attachment',
                  onPressed: widget.enabled
                      ? () => widget.onChanged(null)
                      : null,
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
              ],
            ),
          )
        else
          Row(
            children: [
              Expanded(
                child: _MediaButton(
                  icon: Icons.add_a_photo_outlined,
                  label: 'Photo',
                  onTap: widget.enabled ? _handlePhotoTap : null,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MediaButton(
                  icon: Icons.mic_none_rounded,
                  label: 'Audio',
                  onTap: widget.enabled ? _handleAudioTap : null,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MediaButton(
                  icon: Icons.videocam_outlined,
                  label: 'Video',
                  onTap: widget.enabled ? _handleVideoTap : null,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _MediaButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _MediaButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 17),
      label: Text(label, style: const TextStyle(fontSize: 12.5)),
      style: OutlinedButton.styleFrom(
        foregroundColor: YaadeinColors.ink,
        side: const BorderSide(color: YaadeinColors.border),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
