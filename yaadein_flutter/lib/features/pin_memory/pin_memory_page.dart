import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../core/app_constants.dart';
import '../../core/app_theme.dart';
import '../../providers/location_provider.dart';
import '../../providers/places_provider.dart';
import '../../providers/session_provider.dart';
import '../../widgets/tag_chip.dart';
import 'widgets/pin_media_section.dart';
import 'widgets/pin_place_selector.dart';

/// Screen for pinning a sourced memory to an existing or newly created place,
/// with optional photo upload via Serverpod file storage.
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

  Place? _selectedPlace;
  String _newPlaceName = '';
  late double _newLatitude;
  late double _newLongitude;

  String _selectedTag = 'historical';
  final Set<String> _selectedHashtags = <String>{};
  AppLanguage _detectedLanguage = AppLanguage.en;
  bool _permissionConfirmed = false;

  PickedMemoryMedia? _attachment;

  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _newLatitude = widget.locationProvider.latitude;
    _newLongitude = widget.locationProvider.longitude;
    _titleController.addListener(_updateDetectedLanguage);
    _bodyController.addListener(_updateDetectedLanguage);

    if (widget.initialPlaceId != null) {
      final match = widget.placesProvider.places.where(
        (p) => p.place.id == widget.initialPlaceId,
      );
      if (match.isNotEmpty) {
        _selectedPlace = match.first.place;
      }
    }
  }

  @override
  void dispose() {
    _titleController.removeListener(_updateDetectedLanguage);
    _bodyController.removeListener(_updateDetectedLanguage);
    _titleController.dispose();
    _bodyController.dispose();
    _sourceController.dispose();
    super.dispose();
  }

  void _updateDetectedLanguage() {
    final next = detectLanguageFromScript(
      '${_titleController.text} ${_bodyController.text}',
    );
    if (next != _detectedLanguage) {
      setState(() => _detectedLanguage = next);
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    final source = _sourceController.text.trim();
    final cleanedNewName = _newPlaceName.trim();

    if (_selectedPlace == null && cleanedNewName.length < 3) {
      setState(
        () => _errorMessage =
            'Please select an existing place or type a new place name (at least 3 characters).',
      );
      return;
    }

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
    if (_selectedHashtags.isEmpty || _selectedHashtags.length > 3) {
      setState(
        () => _errorMessage =
            'Please pick 1 to 3 hashtags (e.g. #food, #college) so visitors can filter memories.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      Place targetPlace;
      if (_selectedPlace != null) {
        targetPlace = _selectedPlace!;
      } else {
        targetPlace = await widget.placesProvider.createPlace(
          name: cleanedNewName,
          primaryTag: _selectedTag,
          latitude: _newLatitude,
          longitude: _newLongitude,
        );
      }

      final placeId = targetPlace.id!;

      var mediaType = MemoryMediaType.text;
      String? mediaPath;
      int? mediaDuration;
      if (_attachment != null) {
        mediaType = _attachment!.type;
        mediaDuration = _attachment!.durationSeconds;
        mediaPath = await widget.placesProvider.uploadMemoryMedia(
          placeId: placeId,
          mediaType: _attachment!.type,
          fileExtension: _attachment!.extension,
          bytes: _attachment!.bytes,
          durationSeconds: _attachment!.durationSeconds,
        );
      }

      await widget.placesProvider.pinMemory(
        placeId: placeId,
        category: categoryForCanonicalTag(_selectedTag),
        language: _detectedLanguage,
        title: title,
        body: body,
        source: source,
        permissionConfirmed: _permissionConfirmed,
        viewerLanguage: widget.sessionProvider.language,
        userLatitude: widget.locationProvider.latitude,
        userLongitude: widget.locationProvider.longitude,
        favouriteTags:
            widget.sessionProvider.profile?.favouriteTags ?? const <String>[],
        mediaType: mediaType,
        mediaPath: mediaPath,
        mediaDurationSeconds: mediaDuration,
        hashtags: _selectedHashtags.toList(),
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
          _selectedPlace = null;
          _newPlaceName = '';
          _selectedHashtags.clear();
          _permissionConfirmed = false;
          _attachment = null;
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
      listenable: Listenable.merge([
        widget.placesProvider,
        widget.locationProvider,
      ]),
      builder: (context, _) {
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

                      // 1. Place search / GPS / mini-map.
                      Text('LOCATION *', style: textTheme.labelSmall),
                      const SizedBox(height: 6),
                      PinPlaceSelector(
                        viewerLanguage: viewerLang,
                        placesProvider: widget.placesProvider,
                        locationProvider: widget.locationProvider,
                        selectedPlace: _selectedPlace,
                        newPlaceName: _newPlaceName,
                        newLatitude: _newLatitude,
                        newLongitude: _newLongitude,
                        enabled: !_isSubmitting,
                        onSelectedPlaceChanged: (p) =>
                            setState(() => _selectedPlace = p),
                        onNewPlaceNameChanged: (v) =>
                            setState(() => _newPlaceName = v),
                        onNewCoordinatesChanged: (lat, lng) => setState(() {
                          _newLatitude = lat;
                          _newLongitude = lng;
                        }),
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

                      // 2b. Hashtag chips (1-3 required from the 11 hashtags).
                      Text(
                        'HASHTAGS * (PICK 1–3)',
                        style: textTheme.labelSmall,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: kMemoryHashtags.map((tag) {
                          final selected = _selectedHashtags.contains(tag);
                          return FilterChip(
                            label: Text('#$tag'),
                            selected: selected,
                            selectedColor: YaadeinColors.terracotta,
                            backgroundColor: YaadeinColors.card,
                            checkmarkColor: Colors.white,
                            labelStyle: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: selected ? Colors.white : YaadeinColors.ink,
                            ),
                            side: BorderSide(
                              color: selected
                                  ? YaadeinColors.terracotta
                                  : YaadeinColors.border,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            onSelected: _isSubmitting
                                ? null
                                : (val) {
                                    setState(() {
                                      if (val) {
                                        if (_selectedHashtags.length >= 3) {
                                          _errorMessage =
                                              'You can select up to 3 hashtags.';
                                        } else {
                                          _selectedHashtags.add(tag);
                                          _errorMessage = null;
                                        }
                                      } else {
                                        _selectedHashtags.remove(tag);
                                      }
                                    });
                                  },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 18),

                      // 3. Title.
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

                      // 4. Story body + live detected language label.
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
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Add a short written summary so visitors and the AI can use it',
                              style: textTheme.bodyMedium?.copyWith(
                                fontSize: 11.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: YaadeinColors.brassSoft,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'Detected: ${switch (_detectedLanguage) {
                                AppLanguage.en => 'English',
                                AppLanguage.hi => 'Hindi',
                                AppLanguage.te => 'Telugu',
                              }}',
                              style: textTheme.labelSmall?.copyWith(
                                color: YaadeinColors.ink,
                                fontSize: 10.5,
                              ),
                            ),
                          ),
                        ],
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

                      // 7. Optional Photo / Audio / Video attachment.
                      PinMediaSection(
                        attachment: _attachment,
                        enabled: !_isSubmitting,
                        onChanged: (next) => setState(() {
                          _attachment = next;
                          _errorMessage = null;
                        }),
                        onError: (msg) => setState(() => _errorMessage = msg),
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
                            color: YaadeinColors.terracotta.withValues(
                              alpha: 0.1,
                            ),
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
                        label: Text(
                          _isSubmitting ? 'Pinning...' : 'Pin Memory',
                        ),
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
