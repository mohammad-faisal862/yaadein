import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../../client.dart';
import '../../../core/app_theme.dart';

/// Camera Overlay screen: lets visitors align the historic "Then" photo over a
/// live camera preview (with opacity slider) or fall back to picking a photo
/// from gallery/files on laptops or browsers without camera access.
class CameraOverlayPage extends StatefulWidget {
  final int placeId;
  final String placeName;
  final String thenImageAsset;
  final String thenYearLabel;

  const CameraOverlayPage({
    super.key,
    required this.placeId,
    required this.placeName,
    required this.thenImageAsset,
    required this.thenYearLabel,
  });

  @override
  State<CameraOverlayPage> createState() => _CameraOverlayPageState();
}

class _CameraOverlayPageState extends State<CameraOverlayPage> {
  final _picker = ImagePicker();

  CameraController? _cameraController;
  bool _cameraRequested = false;
  bool _cameraLoading = false;
  String? _cameraError;

  double _overlayOpacity = 0.45;
  Uint8List? _capturedBytes;
  String? _capturedExt;
  bool _permissionConfirmed = false;
  bool _isSaving = false;
  String? _saveError;

  static const int _maxBytes = 5 * 1024 * 1024;
  static const Set<String> _allowedExts = {'jpg', 'jpeg', 'png', 'webp'};

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _initCamera() async {
    setState(() {
      _cameraRequested = true;
      _cameraLoading = true;
      _cameraError = null;
    });

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() {
          _cameraError =
              'No camera was detected on this device. You can pick a photo from your files or gallery instead.';
        });
        return;
      }

      final controller = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() => _cameraController = controller);
    } on CameraException catch (e) {
      if (!mounted) return;
      setState(() {
        _cameraError =
            'Camera permission denied or unavailable (${e.code}). Pick a photo from gallery/files instead.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _cameraError =
            'Camera is unavailable in this preview. Pick a photo from gallery/files instead.';
      });
    } finally {
      if (mounted) {
        setState(() => _cameraLoading = false);
      }
    }
  }

  Future<void> _captureFromCamera() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return;

    try {
      final file = await controller.takePicture();
      final bytes = await file.readAsBytes();
      final ext = _extractExt(file.name);
      setState(() {
        _capturedBytes = bytes;
        _capturedExt = _allowedExts.contains(ext) ? ext : 'jpg';
        _saveError = null;
      });
    } catch (e) {
      setState(() => _saveError = 'Could not capture photo: $e');
    }
  }

  Future<void> _pickFromGallery() async {
    setState(() => _saveError = null);
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1800,
        imageQuality: 85,
      );
      if (picked == null) return;

      final bytes = await picked.readAsBytes();
      final ext = _extractExt(picked.name);
      if (!_allowedExts.contains(ext)) {
        setState(() => _saveError = 'Only JPG, PNG, or WebP photos allowed.');
        return;
      }
      if (bytes.isEmpty || bytes.lengthInBytes > _maxBytes) {
        setState(() => _saveError = 'Photo must be smaller than 5 MB.');
        return;
      }

      setState(() {
        _capturedBytes = bytes;
        _capturedExt = ext;
      });
    } catch (e) {
      setState(() => _saveError = 'Could not read photo: $e');
    }
  }

  String _extractExt(String name) {
    final dot = name.lastIndexOf('.');
    if (dot == -1 || dot == name.length - 1) return 'jpg';
    return name.substring(dot + 1).toLowerCase();
  }

  Future<void> _saveNowPhoto() async {
    final bytes = _capturedBytes;
    final ext = _capturedExt;
    if (bytes == null || ext == null) return;

    if (!_permissionConfirmed) {
      setState(() {
        _saveError = 'Please confirm permission to share this photo.';
      });
      return;
    }

    setState(() {
      _isSaving = true;
      _saveError = null;
    });

    try {
      final info = await client.thenNow.createNowUploadDescription(
        widget.placeId,
        ext,
        bytes.lengthInBytes,
      );
      final uploader = FileUploader(info.uploadDescription);
      final uploaded = await uploader.uploadByteData(
        ByteData.sublistView(bytes),
      );
      if (!uploaded) {
        throw MemoryValidationException(
          message: 'Upload failed before reaching storage.',
        );
      }
      final verified = await client.thenNow.verifyNowUpload(info.path);
      if (!verified) {
        throw MemoryValidationException(
          message: 'Uploaded photo failed verification.',
        );
      }

      final saved = await client.thenNow.saveNowPhoto(
        widget.placeId,
        info.path,
        _permissionConfirmed,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Now photo saved to Then & Now!'),
          backgroundColor: YaadeinColors.tagNature,
        ),
      );
      Navigator.of(context).pop(saved);
    } on MemoryValidationException catch (e) {
      setState(() => _saveError = e.message);
    } catch (e) {
      debugPrint('saveNowPhoto failed: $e');
      setState(() => _saveError = 'Could not save photo right now.');
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back_rounded),
          iconSize: 24,
          style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text('Then & Now · ${widget.placeName}'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: _capturedBytes != null
                  ? _buildReviewView(textTheme)
                  : _cameraController != null &&
                        _cameraController!.value.isInitialized
                  ? _buildLiveCameraView(textTheme)
                  : _buildPermissionOrFallbackView(textTheme),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPermissionOrFallbackView(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AspectRatio(
            aspectRatio: 16 / 10,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(widget.thenImageAsset, fit: BoxFit.cover),
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: YaadeinColors.ink.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Then - ${widget.thenYearLabel}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text('Align the past with your lens', style: textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(
          'Yaadein needs camera access only while you line up the historic "${widget.thenYearLabel}" photo on top of the live view to capture a matching "Now" shot. No GPS location is stored.',
          style: textTheme.bodyMedium?.copyWith(color: YaadeinColors.ink),
        ),
        if (_cameraError != null) ...[
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: YaadeinColors.terracotta.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: YaadeinColors.terracotta.withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              _cameraError!,
              style: const TextStyle(
                color: YaadeinColors.terracottaDark,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: _cameraLoading ? null : _initCamera,
          icon: _cameraLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.camera_alt_rounded, size: 18),
          label: Text(
            _cameraLoading
                ? 'Opening camera...'
                : _cameraRequested
                ? 'Retry Camera'
                : 'Allow Camera & Open Overlay',
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _cameraLoading ? null : _pickFromGallery,
          icon: const Icon(Icons.photo_library_outlined, size: 18),
          label: const Text('Pick photo from gallery / files instead'),
          style: OutlinedButton.styleFrom(
            foregroundColor: YaadeinColors.ink,
            side: const BorderSide(color: YaadeinColors.border),
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLiveCameraView(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AspectRatio(
            aspectRatio: 4 / 3,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CameraPreview(_cameraController!),
                IgnorePointer(
                  child: Opacity(
                    opacity: _overlayOpacity,
                    child: Image.asset(
                      widget.thenImageAsset,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: YaadeinColors.ink.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Overlay: ${widget.thenYearLabel} (${(_overlayOpacity * 100).round()}%)',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            const Text('Overlay opacity', style: TextStyle(fontSize: 12.5)),
            Expanded(
              child: Slider(
                value: _overlayOpacity,
                min: 0.0,
                max: 0.85,
                activeColor: YaadeinColors.terracotta,
                onChanged: (v) => setState(() => _overlayOpacity = v),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: _captureFromCamera,
          icon: const Icon(Icons.camera_rounded, size: 20),
          label: const Text('Capture Now Photo'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _pickFromGallery,
          icon: const Icon(Icons.photo_library_outlined, size: 18),
          label: const Text('Or pick from gallery / files'),
          style: OutlinedButton.styleFrom(
            foregroundColor: YaadeinColors.ink,
            side: const BorderSide(color: YaadeinColors.border),
            minimumSize: const Size(double.infinity, 46),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewView(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.memory(
            _capturedBytes!,
            height: 240,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _isSaving
              ? null
              : () => setState(() {
                  _capturedBytes = null;
                  _capturedExt = null;
                  _saveError = null;
                }),
          icon: const Icon(Icons.refresh_rounded, size: 18),
          label: const Text('Retake / Choose another photo'),
          style: OutlinedButton.styleFrom(
            foregroundColor: YaadeinColors.ink,
            side: const BorderSide(color: YaadeinColors.border),
            minimumSize: const Size(double.infinity, 44),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: YaadeinColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _permissionConfirmed
                  ? YaadeinColors.tagNature
                  : YaadeinColors.border,
            ),
          ),
          child: CheckboxListTile(
            value: _permissionConfirmed,
            enabled: !_isSaving,
            activeColor: YaadeinColors.tagNature,
            onChanged: (val) => setState(
              () => _permissionConfirmed = val ?? false,
            ),
            title: const Text(
              'I have permission to share this photo *',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Required: confirms you took or have permission to publish this photo.',
              style: TextStyle(fontSize: 12),
            ),
            controlAffinity: ListTileControlAffinity.leading,
          ),
        ),
        if (_saveError != null) ...[
          const SizedBox(height: 12),
          Text(
            _saveError!,
            style: const TextStyle(
              color: YaadeinColors.terracottaDark,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: _isSaving ? null : _saveNowPhoto,
          icon: _isSaving
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.check_circle_outline_rounded, size: 18),
          label: Text(_isSaving ? 'Uploading...' : 'Save Now Photo'),
        ),
      ],
    );
  }
}
