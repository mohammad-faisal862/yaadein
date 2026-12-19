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

abstract class MemoryTranslation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MemoryTranslation._({
    this.id,
    required this.memoryId,
    required this.language,
    required this.title,
    required this.body,
  });

  factory MemoryTranslation({
    int? id,
    required int memoryId,
    required _ih6qz9bo.AppLanguage language,
    required String title,
    required String body,
  }) = _MemoryTranslationImpl;

  factory MemoryTranslation.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemoryTranslation(
      id: jsonSerialization['id'] as int?,
      memoryId: jsonSerialization['memoryId'] as int,
      language: _ih6qz9bo.AppLanguage.fromJson(
        (jsonSerialization['language'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int memoryId;

  _ih6qz9bo.AppLanguage language;

  String title;

  String body;

  /// Returns a shallow copy of this [MemoryTranslation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MemoryTranslation copyWith({
    int? id,
    int? memoryId,
    _ih6qz9bo.AppLanguage? language,
    String? title,
    String? body,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemoryTranslation',
      if (id != null) 'id': id,
      'memoryId': memoryId,
      'language': language.toJson(),
      'title': title,
      'body': body,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemoryTranslation',
      if (id != null) 'id': id,
      'memoryId': memoryId,
      'language': language.toJson(),
      'title': title,
      'body': body,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemoryTranslationImpl extends MemoryTranslation {
  _MemoryTranslationImpl({
    int? id,
    required int memoryId,
    required _ih6qz9bo.AppLanguage language,
    required String title,
    required String body,
  }) : super._(
         id: id,
         memoryId: memoryId,
         language: language,
         title: title,
         body: body,
       );

  /// Returns a shallow copy of this [MemoryTranslation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MemoryTranslation copyWith({
    Object? id = _Undefined,
    int? memoryId,
    _ih6qz9bo.AppLanguage? language,
    String? title,
    String? body,
  }) {
    return MemoryTranslation(
      id: id is int? ? id : this.id,
      memoryId: memoryId ?? this.memoryId,
      language: language ?? this.language,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }
}
