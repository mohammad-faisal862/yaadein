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
import 'app_language.dart' as _ih6qz9bo;
import 'memory_media_type.dart' as _ipbantcb;

abstract class HistoryCitation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HistoryCitation._({
    required this.index,
    required this.memoryId,
    required this.title,
    required this.sourceName,
    this.sourceUrl,
    required this.authorNickname,
    required this.originalLanguage,
    required this.isTranslated,
    _ipbantcb.MemoryMediaType? mediaType,
  }) : mediaType = mediaType ?? _ipbantcb.MemoryMediaType.text;

  factory HistoryCitation({
    required int index,
    required int memoryId,
    required String title,
    required String sourceName,
    String? sourceUrl,
    required String authorNickname,
    required _ih6qz9bo.AppLanguage originalLanguage,
    required bool isTranslated,
    _ipbantcb.MemoryMediaType? mediaType,
  }) = _HistoryCitationImpl;

  factory HistoryCitation.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoryCitation(
      index: jsonSerialization['index'] as int,
      memoryId: jsonSerialization['memoryId'] as int,
      title: jsonSerialization['title'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String?,
      authorNickname: jsonSerialization['authorNickname'] as String,
      originalLanguage: _ih6qz9bo.AppLanguage.fromJson(
        (jsonSerialization['originalLanguage'] as String),
      ),
      isTranslated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isTranslated'],
      ),
      mediaType: jsonSerialization['mediaType'] == null
          ? null
          : _ipbantcb.MemoryMediaType.fromJson(
              (jsonSerialization['mediaType'] as String),
            ),
    );
  }

  int index;

  int memoryId;

  String title;

  String sourceName;

  String? sourceUrl;

  String authorNickname;

  _ih6qz9bo.AppLanguage originalLanguage;

  bool isTranslated;

  _ipbantcb.MemoryMediaType mediaType;

  /// Returns a shallow copy of this [HistoryCitation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HistoryCitation copyWith({
    int? index,
    int? memoryId,
    String? title,
    String? sourceName,
    String? sourceUrl,
    String? authorNickname,
    _ih6qz9bo.AppLanguage? originalLanguage,
    bool? isTranslated,
    _ipbantcb.MemoryMediaType? mediaType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoryCitation',
      'index': index,
      'memoryId': memoryId,
      'title': title,
      'sourceName': sourceName,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      'authorNickname': authorNickname,
      'originalLanguage': originalLanguage.toJson(),
      'isTranslated': isTranslated,
      'mediaType': mediaType.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoryCitation',
      'index': index,
      'memoryId': memoryId,
      'title': title,
      'sourceName': sourceName,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      'authorNickname': authorNickname,
      'originalLanguage': originalLanguage.toJson(),
      'isTranslated': isTranslated,
      'mediaType': mediaType.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HistoryCitationImpl extends HistoryCitation {
  _HistoryCitationImpl({
    required int index,
    required int memoryId,
    required String title,
    required String sourceName,
    String? sourceUrl,
    required String authorNickname,
    required _ih6qz9bo.AppLanguage originalLanguage,
    required bool isTranslated,
    _ipbantcb.MemoryMediaType? mediaType,
  }) : super._(
         index: index,
         memoryId: memoryId,
         title: title,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         authorNickname: authorNickname,
         originalLanguage: originalLanguage,
         isTranslated: isTranslated,
         mediaType: mediaType,
       );

  /// Returns a shallow copy of this [HistoryCitation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HistoryCitation copyWith({
    int? index,
    int? memoryId,
    String? title,
    String? sourceName,
    Object? sourceUrl = _Undefined,
    String? authorNickname,
    _ih6qz9bo.AppLanguage? originalLanguage,
    bool? isTranslated,
    _ipbantcb.MemoryMediaType? mediaType,
  }) {
    return HistoryCitation(
      index: index ?? this.index,
      memoryId: memoryId ?? this.memoryId,
      title: title ?? this.title,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl is String? ? sourceUrl : this.sourceUrl,
      authorNickname: authorNickname ?? this.authorNickname,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      isTranslated: isTranslated ?? this.isTranslated,
      mediaType: mediaType ?? this.mediaType,
    );
  }
}
