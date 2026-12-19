/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yaadein_client/src/protocol/protocol.dart' as _ii28pb1d;
import 'app_language.dart' as _ih6qz9bo;
import 'history_citation.dart' as _ifks72uz;

abstract class HistoryAnswer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HistoryAnswer._({
    required this.answer,
    required this.language,
    required this.grounded,
    required this.citations,
  });

  factory HistoryAnswer({
    required String answer,
    required _ih6qz9bo.AppLanguage language,
    required bool grounded,
    required List<_ifks72uz.HistoryCitation> citations,
  }) = _HistoryAnswerImpl;

  factory HistoryAnswer.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoryAnswer(
      answer: jsonSerialization['answer'] as String,
      language: _ih6qz9bo.AppLanguage.fromJson(
        (jsonSerialization['language'] as String),
      ),
      grounded: _isc.BoolJsonExtension.fromJson(jsonSerialization['grounded']),
      citations: _ii28pb1d.Protocol()
          .deserialize<List<_ifks72uz.HistoryCitation>>(
            jsonSerialization['citations'],
          ),
    );
  }

  String answer;

  _ih6qz9bo.AppLanguage language;

  bool grounded;

  List<_ifks72uz.HistoryCitation> citations;

  /// Returns a shallow copy of this [HistoryAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HistoryAnswer copyWith({
    String? answer,
    _ih6qz9bo.AppLanguage? language,
    bool? grounded,
    List<_ifks72uz.HistoryCitation>? citations,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoryAnswer',
      'answer': answer,
      'language': language.toJson(),
      'grounded': grounded,
      'citations': citations.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoryAnswer',
      'answer': answer,
      'language': language.toJson(),
      'grounded': grounded,
      'citations': citations.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HistoryAnswerImpl extends HistoryAnswer {
  _HistoryAnswerImpl({
    required String answer,
    required _ih6qz9bo.AppLanguage language,
    required bool grounded,
    required List<_ifks72uz.HistoryCitation> citations,
  }) : super._(
         answer: answer,
         language: language,
         grounded: grounded,
         citations: citations,
       );

  /// Returns a shallow copy of this [HistoryAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HistoryAnswer copyWith({
    String? answer,
    _ih6qz9bo.AppLanguage? language,
    bool? grounded,
    List<_ifks72uz.HistoryCitation>? citations,
  }) {
    return HistoryAnswer(
      answer: answer ?? this.answer,
      language: language ?? this.language,
      grounded: grounded ?? this.grounded,
      citations:
          citations ?? this.citations.map((e0) => e0.copyWith()).toList(),
    );
  }
}
