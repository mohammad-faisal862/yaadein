import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../utils/yaadein_helpers.dart';

/// Deterministic, strictly grounded Q&A endpoint ("What's the history here?").
/// Uses ONLY stored, sourced, permitted memories for the target place — zero
/// external AI or unverified facts.
class HistoryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const Set<String> _stopWords = <String>{
    'the',
    'is',
    'are',
    'was',
    'were',
    'what',
    'whats',
    'who',
    'where',
    'when',
    'why',
    'how',
    'here',
    'this',
    'that',
    'there',
    'any',
    'about',
    'tell',
    'has',
    'have',
    'been',
    'and',
    'for',
    'with',
    'from',
  };

  static const Set<String> _broadHints = <String>{
    'history',
    'story',
    'stories',
    'overview',
    'changed',
    'change',
    'about',
    'famous',
    'इतिहास',
    'कहानी',
    'చరిత్ర',
    'కథ',
  };

  /// Answers [question] about [placeId] in [language] using ONLY stored
  /// memories with a non-empty source and confirmed sharing permission.
  Future<HistoryAnswer> askHistory(
    Session session,
    int placeId,
    String question,
    AppLanguage language,
  ) async {
    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      return HistoryAnswer(
        answer: _notFoundMessage(language),
        language: language,
        grounded: false,
        citations: const [],
      );
    }

    final allMemories = await Memory.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.createdAt.desc(),
    );

    // Strictly require non-empty source and sharing permission.
    final eligible = allMemories
        .where(
          (m) =>
              m.sourceName.trim().isNotEmpty &&
              m.permission != MemoryPermission.privateDraft,
        )
        .toList();

    if (eligible.isEmpty) {
      return HistoryAnswer(
        answer: _nothingSourcedMessage(language),
        language: language,
        grounded: false,
        citations: const [],
      );
    }

    final memoryIds = eligible.map((m) => m.id).nonNulls.toSet();
    final translations = memoryIds.isEmpty
        ? <MemoryTranslation>[]
        : await MemoryTranslation.db.find(
            session,
            where: (t) => t.memoryId.inSet(memoryIds),
          );

    final translationsById = <int, List<MemoryTranslation>>{};
    for (final tr in translations) {
      translationsById.putIfAbsent(tr.memoryId, () => []).add(tr);
    }

    final views = eligible
        .map(
          (m) => buildMemoryView(
            m,
            translationsById[m.id] ?? const [],
            language,
          ),
        )
        .toList();

    final keywords = _extractKeywords(question);
    final isBroad =
        keywords.isEmpty || keywords.any((k) => _broadHints.contains(k));

    List<MemoryView> selected;
    if (keywords.isEmpty) {
      selected = views;
    } else {
      final scored = <({MemoryView view, int score})>[];
      for (final v in views) {
        final score = _scoreMemory(v, keywords);
        if (score > 0) {
          scored.add((view: v, score: score));
        }
      }
      if (scored.isNotEmpty) {
        scored.sort((a, b) => b.score.compareTo(a.score));
        selected = scored.map((e) => e.view).toList();
      } else if (isBroad) {
        selected = views;
      } else {
        return HistoryAnswer(
          answer: _noMatchingTopicMessage(language),
          language: language,
          grounded: false,
          citations: const [],
        );
      }
    }

    final topViews = selected.take(5).toList();
    final buffer = StringBuffer();
    final citations = <HistoryCitation>[];

    for (var i = 0; i < topViews.length; i++) {
      final view = topViews[i];
      final mem = view.memory;
      final index = i + 1;

      if (i > 0) buffer.writeln('\n');
      if (!view.isTranslated && mem.originalLanguage != language) {
        buffer.write('[Original - ${_languageLabel(mem.originalLanguage)}] ');
      }
      buffer.write('${view.displayTitle}: ${view.displayBody} [$index]');

      citations.add(
        HistoryCitation(
          index: index,
          memoryId: mem.id ?? 0,
          title: view.displayTitle,
          sourceName: mem.sourceName,
          sourceUrl: mem.sourceUrl,
          authorNickname: mem.authorLabel,
          originalLanguage: mem.originalLanguage,
          isTranslated: view.isTranslated,
          mediaType: mem.mediaType,
        ),
      );
    }

    return HistoryAnswer(
      answer: buffer.toString(),
      language: language,
      grounded: true,
      citations: citations,
    );
  }

  List<String> _extractKeywords(String question) {
    final cleaned = question.toLowerCase().replaceAll(
      RegExp(r'[^\p{L}\p{N}\s]', unicode: true),
      ' ',
    );
    return cleaned
        .split(RegExp(r'\s+'))
        .where((w) => w.length >= 3 && !_stopWords.contains(w))
        .toSet()
        .toList();
  }

  int _scoreMemory(MemoryView view, List<String> keywords) {
    final haystack = [
      view.displayTitle,
      view.displayBody,
      view.memory.title,
      view.memory.body,
      view.primaryTag,
      ...view.memory.tags,
    ].join(' ').toLowerCase();

    var score = 0;
    for (final kw in keywords) {
      if (haystack.contains(kw)) score++;
    }
    return score;
  }

  String _languageLabel(AppLanguage lang) {
    switch (lang) {
      case AppLanguage.en:
        return 'English';
      case AppLanguage.hi:
        return 'Hindi';
      case AppLanguage.te:
        return 'Telugu';
    }
  }

  String _notFoundMessage(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'This place could not be found.',
    AppLanguage.hi => 'यह स्थान नहीं मिला।',
    AppLanguage.te => 'ఈ ప్రదేశం కనుగొనబడలేదు.',
  };

  String _nothingSourcedMessage(AppLanguage lang) => switch (lang) {
    AppLanguage.en =>
        'Nothing sourced is recorded here yet. Pin a verified memory to help future visitors!',
    AppLanguage.hi =>
        'यहाँ अभी तक कोई स्रोत-सहित याद दर्ज नहीं है। कृपया पहली प्रमाणित याद जोड़ें!',
    AppLanguage.te =>
        'ఇక్కడ ఇంకా ఆధారాలతో కూడిన జ్ఞాపకం ఏదీ నమోదు కాలేదు. దయచేసి మొదటి జ్ఞాపకాన్ని పిన్ చేయండి!',
  };

  String _noMatchingTopicMessage(AppLanguage lang) => switch (lang) {
    AppLanguage.en =>
        'Nothing sourced is recorded for that specific question yet. Try another question or pin a sourced memory!',
    AppLanguage.hi =>
        'इस विषय पर अभी कोई स्रोत-सहित जानकारी दर्ज नहीं है। कोई और प्रश्न पूछें या नई याद जोड़ें!',
    AppLanguage.te =>
        'ఈ అంశంపై ఇంకా ఆధారాలతో కూడిన సమాచారం లేదు. మరో ప్రశ్న అడగండి లేదా కొత్త జ్ఞాపకాన్ని పిన్ చేయండి!',
  };
}
