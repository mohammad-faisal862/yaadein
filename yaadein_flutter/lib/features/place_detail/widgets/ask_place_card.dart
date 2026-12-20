import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../../client.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_theme.dart';
import '../../../core/external_link.dart';

/// Strictly grounded "Ask about this place" Q&A card on the Place Page.
class AskPlaceCard extends StatefulWidget {
  final int placeId;
  final AppLanguage language;
  final VoidCallback onPinMemory;

  const AskPlaceCard({
    super.key,
    required this.placeId,
    required this.language,
    required this.onPinMemory,
  });

  @override
  State<AskPlaceCard> createState() => _AskPlaceCardState();
}

class _AskPlaceCardState extends State<AskPlaceCard> {
  final _questionController = TextEditingController();
  HistoryAnswer? _answer;
  String? _lastQuestion;
  bool _isLoading = false;
  String? _error;

  static const List<String> _presets = <String>[
    "What's the history here?",
    'Any food stories?',
    'How has it changed?',
  ];

  @override
  void didUpdateWidget(covariant AskPlaceCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Re-run the active question automatically when the visitor switches EN/HI/TE.
    if (oldWidget.language != widget.language &&
        _lastQuestion != null &&
        _lastQuestion!.isNotEmpty) {
      _ask(_lastQuestion!);
    }
  }

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  Future<void> _ask(String question) async {
    final q = question.trim();
    if (q.isEmpty) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _lastQuestion = q;
      _questionController.text = q;
      _isLoading = true;
      _error = null;
    });

    try {
      final result = await client.history.askHistory(
        widget.placeId,
        q,
        widget.language,
      );
      if (!mounted) return;
      setState(() => _answer = result);
    } catch (e) {
      debugPrint('askHistory failed: $e');
      if (!mounted) return;
      setState(() {
        _error = 'Could not check sourced memories right now. Please retry.';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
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
                  Icons.auto_awesome_rounded,
                  size: 18,
                  color: YaadeinColors.terracotta,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Ask about this place',
                    style: textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Answers strictly from stored, sourced memories — never outside AI.',
              style: textTheme.bodyMedium?.copyWith(fontSize: 12),
            ),
            const SizedBox(height: 12),

            // Preset question chips.
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _presets.map((preset) {
                final selected = _lastQuestion == preset;
                return ActionChip(
                  label: Text(preset),
                  backgroundColor: selected
                      ? YaadeinColors.terracotta.withValues(alpha: 0.14)
                      : YaadeinColors.parchment,
                  side: BorderSide(
                    color: selected
                        ? YaadeinColors.terracotta
                        : YaadeinColors.border,
                  ),
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: selected
                        ? YaadeinColors.terracottaDark
                        : YaadeinColors.ink,
                  ),
                  onPressed: _isLoading ? null : () => _ask(preset),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),

            // Custom question input.
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _questionController,
                    enabled: !_isLoading,
                    textInputAction: TextInputAction.search,
                    onSubmitted: _ask,
                    decoration: const InputDecoration(
                      hintText: "Ask e.g. What's the history here?",
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _isLoading
                      ? null
                      : () => _ask(_questionController.text),
                  style: FilledButton.styleFrom(
                    backgroundColor: YaadeinColors.ink,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(64, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Ask'),
                ),
              ],
            ),

            if (_isLoading) ...[
              const SizedBox(height: 16),
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: CircularProgressIndicator(
                    color: YaadeinColors.terracotta,
                    strokeWidth: 2.5,
                  ),
                ),
              ),
            ] else if (_error != null) ...[
              const SizedBox(height: 14),
              Text(
                _error!,
                style: const TextStyle(
                  color: YaadeinColors.terracottaDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ] else if (_answer != null) ...[
              const SizedBox(height: 14),
              const Divider(color: YaadeinColors.border),
              const SizedBox(height: 10),
              if (!_answer!.grounded)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: YaadeinColors.parchment,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: YaadeinColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _answer!.answer,
                        style: textTheme.bodyMedium?.copyWith(
                          color: YaadeinColors.ink,
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: widget.onPinMemory,
                        icon: const Icon(
                          Icons.add_location_alt_outlined,
                          size: 16,
                        ),
                        label: const Text('Pin a Memory here'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: YaadeinColors.terracotta,
                          side: const BorderSide(
                            color: YaadeinColors.terracotta,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _answer!.answer,
                      style: textTheme.bodyLarge,
                    ),
                    if (_answer!.citations.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text('CITATIONS', style: textTheme.labelSmall),
                      const SizedBox(height: 6),
                      ..._answer!.citations.map((c) {
                        final hasLink =
                            c.sourceUrl != null &&
                            c.sourceUrl!.trim().isNotEmpty;
                        final showOrig =
                            !c.isTranslated &&
                            c.originalLanguage != widget.language;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: InkWell(
                            onTap: hasLink
                                ? () => launchExternalLink(
                                    context,
                                    c.sourceUrl,
                                  )
                                : null,
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: YaadeinColors.brassSoft.withValues(
                                  alpha: 0.55,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: YaadeinColors.brass.withValues(
                                    alpha: 0.35,
                                  ),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '[${c.index}] ${c.sourceName} · by ${c.authorNickname}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: YaadeinColors.ink,
                                          ),
                                        ),
                                        if (c.mediaType ==
                                                MemoryMediaType.video ||
                                            c.mediaType ==
                                                MemoryMediaType.audio)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 2,
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  c.mediaType ==
                                                          MemoryMediaType.video
                                                      ? Icons.videocam_outlined
                                                      : Icons
                                                            .audiotrack_outlined,
                                                  size: 12,
                                                  color:
                                                      YaadeinColors.terracotta,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  c.mediaType ==
                                                          MemoryMediaType.video
                                                      ? 'Includes video'
                                                      : 'Includes audio',
                                                  style: textTheme.labelSmall
                                                      ?.copyWith(
                                                        fontSize: 10,
                                                        color: YaadeinColors
                                                            .terracottaDark,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        if (showOrig)
                                          Text(
                                            'Original - ${AppStrings.languageName(c.originalLanguage)}',
                                            style: textTheme.labelSmall
                                                ?.copyWith(fontSize: 10),
                                          ),
                                      ],
                                    ),
                                  ),
                                  if (hasLink)
                                    const Icon(
                                      Icons.open_in_new_rounded,
                                      size: 14,
                                      color: YaadeinColors.terracotta,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ],
                ),
            ],
          ],
        ),
      ),
    );
  }
}
