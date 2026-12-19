import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../core/app_constants.dart';
import '../../core/app_strings.dart';
import '../../core/app_theme.dart';
import '../../providers/location_provider.dart';
import '../../providers/places_provider.dart';
import '../../providers/session_provider.dart';
import '../../widgets/tag_chip.dart';

/// Screen for pinning a sourced memory to a place, with optional photo upload
/// via Serverpod file storage.
class PinMemoryPage extends StatefulWidget {
  final SessionProvider sessionProvider;
  final PlacesProvider placesProvider;
  final LocationProvider locationProvider;
  final int? initialPlaceId;
  final ValueChanged<int>? onSavedPlace;
  final VoidCallback? onBackPressed;

  const PinMemoryPage({
    super.key,
    required this.sessionProvider,
    required this.placesProvider,
    required this.locationProvider,
    this.initialPlaceId,
    this.onSavedPlace,
    this.onBackPressed,
  });

  @override
  State<PinMemoryPage> createState() => _PinMemoryPageState();
}

class _PinMemoryPageState extends State<PinMemoryPage> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _sourceController = TextEditingController();
  final _picker = ImagePicker();

  int? _selectedPlaceId;
  String _selectedTag = 'historical';
  late AppLanguage _selectedLanguage;
  bool _permissionConfirmed = false;

  Uint8List? _photoBytes;
  String? _photoExtension;
  String? _photoName;

  bool _isSubmitting = false;
  String? _errorMessage;

  static const int _maxPhotoBytes = 5 * 1024 * 1024;
  static const Set<String> _allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.sessionProvider.language;
    final places = widget.placesProvider.places;
    if (widget.initialPlaceId != null) {
      _selectedPlaceId = widget.initialPlaceId;
    } else if (places.isNotEmpty) {
      _selectedPlaceId = places.first.place.id;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _sourceController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    setState(() => _errorMessage = null);

    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1800,
        imageQuality: 85,
      );
      if (picked == null) return;

      final bytes = await picked.readAsBytes();
      final ext = _extractExtension(picked.name);
      if (!_allowedExtensions.contains(ext)) {
        setState(() {
          _errorMessage = 'Only JPG, PNG, or WebP photos are allowed.';
        });
        return;
      }
      if (bytes.isEmpty || bytes.lengthInBytes > _maxPhotoBytes) {
        setState(() {
          _errorMessage = 'Photo must be smaller than 5 MB.';
        });
        return;
      }

      setState(() {
        _photoBytes = bytes;
        _photoExtension = ext;
        _photoName = picked.name;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Could not read selected photo: $e';
      });
    }
  }

  String _extractExtension(String fileName) {
    final dot = fileName.lastIndexOf('.');
    if (dot == -1 || dot == fileName.length - 1) return '';
    return fileName.substring(dot + 1).toLowerCase();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    final placeId = _selectedPlaceId;
    if (placeId == null) {
      setState(() => _errorMessage = 'Please select a place first.');
      return;
    }

    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    final source = _sourceController.text.trim();

    if (title.length < 3) {
      setState(
        () => _errorMessage =
            'Title is required (at least 3 characters) so visitors can scan memories.',
      );
      return;
    }
    if (body.length < 10) {
      setState(
        () => _errorMessage =
            'Story is required (at least 10 characters) to share real context.',
      );
      return;
    }
    if (source.length < 2) {
      setState(
        () => _errorMessage =
            'Source is required so every story stays verifiable (e.g., plaque, elder, archive, URL).',
      );
      return;
    }
    if (!_permissionConfirmed) {
      setState(
        () => _errorMessage =
            'Please confirm you have permission to share this story and photo.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      String? photoPath;
      if (_photoBytes != null && _photoExtension != null) {
        photoPath = await widget.placesProvider.uploadMemoryPhoto(
          placeId: placeId,
          fileExtension: _photoExtension!,
          bytes: _photoBytes!,
        );
      }

      await widget.placesProvider.pinMemory(
        placeId: placeId,
        category: categoryForCanonicalTag(_selectedTag),
        language: _selectedLanguage,
        title: title,
        body: body,
        source: source,
        permissionConfirmed: _permissionConfirmed,
        viewerLanguage: widget.sessionProvider.language,
        userLatitude: widget.locationProvider.latitude,
        userLongitude: widget.locationProvider.longitude,
        favouriteTags:
            widget.sessionProvider.profile?.favouriteTags ?? const <String>[],
        photoPath: photoPath,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Memory pinned with its source.'),
          backgroundColor: YaadeinColors.tagNature,
        ),
      );

      if (widget.onSavedPlace != null) {
        _titleController.clear();
        _bodyController.clear();
        _sourceController.clear();
        setState(() {
          _permissionConfirmed = false;
          _photoBytes = null;
          _photoExtension = null;
          _photoName = null;
        });
        widget.onSavedPlace!(placeId);
      } else {
        Navigator.of(context).pop(placeId);
      }
    } on MemoryValidationException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(
        () => _errorMessage = 'Could not save memory right now. Please retry.',
      );
      debugPrint('pinMemory failed: $e');
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: widget.placesProvider,
      builder: (context, _) {
        final places = widget.placesProvider.places;
        if (_selectedPlaceId == null && places.isNotEmpty) {
          _selectedPlaceId = places.first.place.id;
        }
        final viewerLang = widget.sessionProvider.language;

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_rounded),
              iconSize: 24,
              style: IconButton.styleFrom(
                minimumSize: const Size(48, 48),
              ),
              onPressed: widget.onBackPressed ??
                  () => Navigator.of(context).maybePop(),
            ),
            title: const Text('Pin a Memory'),
          ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Share a verifiable local story',
                    style: textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Every memory is attributed to your nickname (${widget.sessionProvider.profile?.nickname ?? 'Guest'}) and requires a source + sharing permission.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 18),

                  // 1. Place selector.
                  Text('PLACE *', style: textTheme.labelSmall),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<int>(
                    initialValue: _selectedPlaceId,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(
                        Icons.place_outlined,
                        color: YaadeinColors.terracotta,
                      ),
                    ),
                    items: places
                        .where((p) => p.place.id != null)
                        .map(
                          (p) => DropdownMenuItem<int>(
                            value: p.place.id!,
                            child: Text(
                              AppStrings.placeName(p.place, viewerLang),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: _isSubmitting
                        ? null
                        : (val) => setState(() => _selectedPlaceId = val),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Required: anchors this memory to a real landmark.',
                    style: textTheme.bodyMedium?.copyWith(fontSize: 11.5),
                  ),
                  const SizedBox(height: 18),

                  // 2. Category chips (5 canonical tags).
                  Text('CATEGORY *', style: textTheme.labelSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: kFavouriteTags.map((tag) {
                      return TagChip(
                        tag: tag,
                        language: viewerLang,
                        selected: _selectedTag == tag,
                        onTap: _isSubmitting
                            ? null
                            : () => setState(() => _selectedTag = tag),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),

                  // 3. Language chips (EN / HI / TE).
                  Text('STORY LANGUAGE *', style: textTheme.labelSmall),
                  const SizedBox(height: 8),
                  Row(
                    children: AppLanguage.values.map((lang) {
                      final selected = lang == _selectedLanguage;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: lang == AppLanguage.te ? 0 : 8,
                          ),
                          child: InkWell(
                            onTap: _isSubmitting
                                ? null
                                : () => setState(() => _selectedLanguage = lang),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selected
                                    ? YaadeinColors.ink
                                    : YaadeinColors.card,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: selected
                                      ? YaadeinColors.ink
                                      : YaadeinColors.border,
                                ),
                              ),
                              child: Text(
                                AppStrings.languageName(lang),
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: selected
                                      ? Colors.white
                                      : YaadeinColors.ink,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),

                  // 4. Title.
                  Text('TITLE *', style: textTheme.labelSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _titleController,
                    maxLength: 120,
                    enabled: !_isSubmitting,
                    decoration: const InputDecoration(
                      hintText: 'e.g., Sunset call from the eastern steps',
                    ),
                  ),
                  Text(
                    'Required (3–120 chars): gives visitors a quick headline.',
                    style: textTheme.bodyMedium?.copyWith(fontSize: 11.5),
                  ),
                  const SizedBox(height: 16),

                  // 5. Story body.
                  Text('STORY *', style: textTheme.labelSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _bodyController,
                    maxLines: 4,
                    maxLength: 2000,
                    enabled: !_isSubmitting,
                    decoration: const InputDecoration(
                      hintText:
                          'Share what happened here, what you saw, or what a local elder told you...',
                      alignLabelWithHint: true,
                    ),
                  ),
                  Text(
                    'Required (10–2000 chars): stored in its original language without inventing translations.',
                    style: textTheme.bodyMedium?.copyWith(fontSize: 11.5),
                  ),
                  const SizedBox(height: 16),

                  // 6. Required Source.
                  Text('SOURCE *', style: textTheme.labelSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _sourceController,
                    maxLength: 200,
                    enabled: !_isSubmitting,
                    decoration: const InputDecoration(
                      hintText:
                          'e.g., ASI Plaque at East Gate, Grandmother, or https://...',
                      prefixIcon: Icon(
                        Icons.menu_book_rounded,
                        color: YaadeinColors.terracotta,
                      ),
                    ),
                  ),
                  Text(
                    'Required: Yaadein never publishes unsourced history so visitors know where a fact came from.',
                    style: textTheme.bodyMedium?.copyWith(fontSize: 11.5),
                  ),
                  const SizedBox(height: 18),

                  // 7. Optional Photo.
                  Text('OPTIONAL PHOTO (JPG / PNG / WEBP, MAX 5 MB)',
                      style: textTheme.labelSmall),
                  const SizedBox(height: 8),
                  if (_photoBytes != null)
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: YaadeinColors.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: YaadeinColors.border),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.memory(
                              _photoBytes!,
                              width: 72,
                              height: 72,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _photoName ?? 'Selected photo',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.titleMedium,
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '${(_photoBytes!.lengthInBytes / 1024).round()} KB · ${_photoExtension?.toUpperCase()}',
                                  style: textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: _isSubmitting
                                ? null
                                : () => setState(() {
                                    _photoBytes = null;
                                    _photoExtension = null;
                                    _photoName = null;
                                  }),
                            icon: const Icon(Icons.delete_outline_rounded),
                          ),
                        ],
                      ),
                    )
                  else
                    OutlinedButton.icon(
                      onPressed: _isSubmitting ? null : _pickPhoto,
                      icon: const Icon(Icons.add_a_photo_outlined, size: 18),
                      label: const Text('Add a photo (optional)'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: YaadeinColors.ink,
                        side: const BorderSide(color: YaadeinColors.border),
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  const SizedBox(height: 18),

                  // 8. Permission checkbox.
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
                      enabled: !_isSubmitting,
                      activeColor: YaadeinColors.tagNature,
                      onChanged: (val) => setState(
                        () => _permissionConfirmed = val ?? false,
                      ),
                      title: const Text(
                        'I have permission to share this *',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: const Text(
                        'Required: confirms you own or have permission to publish this story and any attached photo.',
                        style: TextStyle(fontSize: 12),
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  ),

                  if (_errorMessage != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: YaadeinColors.terracotta.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: YaadeinColors.terracotta.withValues(
                            alpha: 0.35,
                          ),
                        ),
                      ),
                      child: Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: YaadeinColors.terracottaDark,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 22),
                  ElevatedButton.icon(
                    onPressed: _isSubmitting ? null : _submit,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.push_pin_rounded, size: 18),
                    label: Text(_isSubmitting ? 'Pinning...' : 'Pin Memory'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
        );
      },
    );
  }
}
