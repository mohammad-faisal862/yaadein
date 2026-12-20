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
import 'memory.dart' as _imoxzp83;
import 'memory_media_type.dart' as _ipbantcb;

abstract class MemoryView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MemoryView._({
    required this.memory,
    required this.displayTitle,
    required this.displayBody,
    required this.displayLanguage,
    required this.isTranslated,
    required this.primaryTag,
    this.photoUrl,
    _ipbantcb.MemoryMediaType? mediaType,
    this.mediaUrl,
  }) : mediaType = mediaType ?? _ipbantcb.MemoryMediaType.text;

  factory MemoryView({
    required _imoxzp83.Memory memory,
    required String displayTitle,
    required String displayBody,
    required _ih6qz9bo.AppLanguage displayLanguage,
    required bool isTranslated,
    required String primaryTag,
    String? photoUrl,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaUrl,
  }) = _MemoryViewImpl;

  factory MemoryView.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemoryView(
      memory: _ii28pb1d.Protocol().deserialize<_imoxzp83.Memory>(
        jsonSerialization['memory'],
      ),
      displayTitle: jsonSerialization['displayTitle'] as String,
      displayBody: jsonSerialization['displayBody'] as String,
      displayLanguage: _ih6qz9bo.AppLanguage.fromJson(
        (jsonSerialization['displayLanguage'] as String),
      ),
      isTranslated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isTranslated'],
      ),
      primaryTag: jsonSerialization['primaryTag'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      mediaType: jsonSerialization['mediaType'] == null
          ? null
          : _ipbantcb.MemoryMediaType.fromJson(
              (jsonSerialization['mediaType'] as String),
            ),
      mediaUrl: jsonSerialization['mediaUrl'] as String?,
    );
  }

  _imoxzp83.Memory memory;

  String displayTitle;

  String displayBody;

  _ih6qz9bo.AppLanguage displayLanguage;

  bool isTranslated;

  String primaryTag;

  String? photoUrl;

  _ipbantcb.MemoryMediaType mediaType;

  String? mediaUrl;

  /// Returns a shallow copy of this [MemoryView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MemoryView copyWith({
    _imoxzp83.Memory? memory,
    String? displayTitle,
    String? displayBody,
    _ih6qz9bo.AppLanguage? displayLanguage,
    bool? isTranslated,
    String? primaryTag,
    String? photoUrl,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemoryView',
      'memory': memory.toJson(),
      'displayTitle': displayTitle,
      'displayBody': displayBody,
      'displayLanguage': displayLanguage.toJson(),
      'isTranslated': isTranslated,
      'primaryTag': primaryTag,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'mediaType': mediaType.toJson(),
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemoryView',
      'memory': memory.toJsonForProtocol(),
      'displayTitle': displayTitle,
      'displayBody': displayBody,
      'displayLanguage': displayLanguage.toJson(),
      'isTranslated': isTranslated,
      'primaryTag': primaryTag,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'mediaType': mediaType.toJson(),
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemoryViewImpl extends MemoryView {
  _MemoryViewImpl({
    required _imoxzp83.Memory memory,
    required String displayTitle,
    required String displayBody,
    required _ih6qz9bo.AppLanguage displayLanguage,
    required bool isTranslated,
    required String primaryTag,
    String? photoUrl,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaUrl,
  }) : super._(
         memory: memory,
         displayTitle: displayTitle,
         displayBody: displayBody,
         displayLanguage: displayLanguage,
         isTranslated: isTranslated,
         primaryTag: primaryTag,
         photoUrl: photoUrl,
         mediaType: mediaType,
         mediaUrl: mediaUrl,
       );

  /// Returns a shallow copy of this [MemoryView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MemoryView copyWith({
    _imoxzp83.Memory? memory,
    String? displayTitle,
    String? displayBody,
    _ih6qz9bo.AppLanguage? displayLanguage,
    bool? isTranslated,
    String? primaryTag,
    Object? photoUrl = _Undefined,
    _ipbantcb.MemoryMediaType? mediaType,
    Object? mediaUrl = _Undefined,
  }) {
    return MemoryView(
      memory: memory ?? this.memory.copyWith(),
      displayTitle: displayTitle ?? this.displayTitle,
      displayBody: displayBody ?? this.displayBody,
      displayLanguage: displayLanguage ?? this.displayLanguage,
      isTranslated: isTranslated ?? this.isTranslated,
      primaryTag: primaryTag ?? this.primaryTag,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      mediaType: mediaType ?? this.mediaType,
      mediaUrl: mediaUrl is String? ? mediaUrl : this.mediaUrl,
    );
  }
}
