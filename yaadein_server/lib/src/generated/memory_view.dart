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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:yaadein_server/src/generated/protocol.dart' as _iyfwwji5;
import 'app_language.dart' as _ih6qz9bo;
import 'memory.dart' as _imoxzp83;

abstract class MemoryView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  MemoryView._({
    required this.memory,
    required this.displayTitle,
    required this.displayBody,
    required this.displayLanguage,
    required this.isTranslated,
    required this.primaryTag,
    this.photoUrl,
  });

  factory MemoryView({
    required _imoxzp83.Memory memory,
    required String displayTitle,
    required String displayBody,
    required _ih6qz9bo.AppLanguage displayLanguage,
    required bool isTranslated,
    required String primaryTag,
    String? photoUrl,
  }) = _MemoryViewImpl;

  factory MemoryView.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemoryView(
      memory: _iyfwwji5.Protocol().deserialize<_imoxzp83.Memory>(
        jsonSerialization['memory'],
      ),
      displayTitle: jsonSerialization['displayTitle'] as String,
      displayBody: jsonSerialization['displayBody'] as String,
      displayLanguage: _ih6qz9bo.AppLanguage.fromJson(
        (jsonSerialization['displayLanguage'] as String),
      ),
      isTranslated: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isTranslated'],
      ),
      primaryTag: jsonSerialization['primaryTag'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String?,
    );
  }

  _imoxzp83.Memory memory;

  String displayTitle;

  String displayBody;

  _ih6qz9bo.AppLanguage displayLanguage;

  bool isTranslated;

  String primaryTag;

  String? photoUrl;

  /// Returns a shallow copy of this [MemoryView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MemoryView copyWith({
    _imoxzp83.Memory? memory,
    String? displayTitle,
    String? displayBody,
    _ih6qz9bo.AppLanguage? displayLanguage,
    bool? isTranslated,
    String? primaryTag,
    String? photoUrl,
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
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  }) : super._(
         memory: memory,
         displayTitle: displayTitle,
         displayBody: displayBody,
         displayLanguage: displayLanguage,
         isTranslated: isTranslated,
         primaryTag: primaryTag,
         photoUrl: photoUrl,
       );

  /// Returns a shallow copy of this [MemoryView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MemoryView copyWith({
    _imoxzp83.Memory? memory,
    String? displayTitle,
    String? displayBody,
    _ih6qz9bo.AppLanguage? displayLanguage,
    bool? isTranslated,
    String? primaryTag,
    Object? photoUrl = _Undefined,
  }) {
    return MemoryView(
      memory: memory ?? this.memory.copyWith(),
      displayTitle: displayTitle ?? this.displayTitle,
      displayBody: displayBody ?? this.displayBody,
      displayLanguage: displayLanguage ?? this.displayLanguage,
      isTranslated: isTranslated ?? this.isTranslated,
      primaryTag: primaryTag ?? this.primaryTag,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
    );
  }
}
