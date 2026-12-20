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
import 'memory_category.dart' as _ilezi8hb;
import 'memory_media_type.dart' as _ipbantcb;
import 'memory_permission.dart' as _iosf6k9p;

abstract class Memory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Memory._({
    this.id,
    required this.placeId,
    this.authorProfileId,
    required this.authorLabel,
    required this.category,
    required this.originalLanguage,
    required this.title,
    required this.body,
    required this.sourceName,
    this.sourceUrl,
    _iosf6k9p.MemoryPermission? permission,
    required this.tags,
    this.hashtags,
    this.photoPath,
    _ipbantcb.MemoryMediaType? mediaType,
    this.mediaPath,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  }) : permission = permission ?? _iosf6k9p.MemoryPermission.publicShare,
       mediaType = mediaType ?? _ipbantcb.MemoryMediaType.text,
       isSeeded = isSeeded ?? false,
       isSample = isSample ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Memory({
    int? id,
    required int placeId,
    int? authorProfileId,
    required String authorLabel,
    required _ilezi8hb.MemoryCategory category,
    required _ih6qz9bo.AppLanguage originalLanguage,
    required String title,
    required String body,
    required String sourceName,
    String? sourceUrl,
    _iosf6k9p.MemoryPermission? permission,
    required List<String> tags,
    List<String>? hashtags,
    String? photoPath,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaPath,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  }) = _MemoryImpl;

  factory Memory.fromJson(Map<String, dynamic> jsonSerialization) {
    return Memory(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      authorProfileId: jsonSerialization['authorProfileId'] as int?,
      authorLabel: jsonSerialization['authorLabel'] as String,
      category: _ilezi8hb.MemoryCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      originalLanguage: _ih6qz9bo.AppLanguage.fromJson(
        (jsonSerialization['originalLanguage'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String?,
      permission: jsonSerialization['permission'] == null
          ? null
          : _iosf6k9p.MemoryPermission.fromJson(
              (jsonSerialization['permission'] as String),
            ),
      tags: _ii28pb1d.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      hashtags: jsonSerialization['hashtags'] == null
          ? null
          : _ii28pb1d.Protocol().deserialize<List<String>>(
              jsonSerialization['hashtags'],
            ),
      photoPath: jsonSerialization['photoPath'] as String?,
      mediaType: jsonSerialization['mediaType'] == null
          ? null
          : _ipbantcb.MemoryMediaType.fromJson(
              (jsonSerialization['mediaType'] as String),
            ),
      mediaPath: jsonSerialization['mediaPath'] as String?,
      isSeeded: jsonSerialization['isSeeded'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSeeded']),
      isSample: jsonSerialization['isSample'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSample']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  int? authorProfileId;

  String authorLabel;

  _ilezi8hb.MemoryCategory category;

  _ih6qz9bo.AppLanguage originalLanguage;

  String title;

  String body;

  String sourceName;

  String? sourceUrl;

  _iosf6k9p.MemoryPermission permission;

  List<String> tags;

  List<String>? hashtags;

  String? photoPath;

  _ipbantcb.MemoryMediaType mediaType;

  String? mediaPath;

  bool isSeeded;

  bool isSample;

  DateTime createdAt;

  /// Returns a shallow copy of this [Memory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Memory copyWith({
    int? id,
    int? placeId,
    int? authorProfileId,
    String? authorLabel,
    _ilezi8hb.MemoryCategory? category,
    _ih6qz9bo.AppLanguage? originalLanguage,
    String? title,
    String? body,
    String? sourceName,
    String? sourceUrl,
    _iosf6k9p.MemoryPermission? permission,
    List<String>? tags,
    List<String>? hashtags = const _isc.$UndefinedList<String>(),
    String? photoPath,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaPath,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Memory',
      if (id != null) 'id': id,
      'placeId': placeId,
      if (authorProfileId != null) 'authorProfileId': authorProfileId,
      'authorLabel': authorLabel,
      'category': category.toJson(),
      'originalLanguage': originalLanguage.toJson(),
      'title': title,
      'body': body,
      'sourceName': sourceName,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      'permission': permission.toJson(),
      'tags': tags.toJson(),
      if (hashtags != null) 'hashtags': hashtags?.toJson(),
      if (photoPath != null) 'photoPath': photoPath,
      'mediaType': mediaType.toJson(),
      if (mediaPath != null) 'mediaPath': mediaPath,
      'isSeeded': isSeeded,
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Memory',
      if (id != null) 'id': id,
      'placeId': placeId,
      if (authorProfileId != null) 'authorProfileId': authorProfileId,
      'authorLabel': authorLabel,
      'category': category.toJson(),
      'originalLanguage': originalLanguage.toJson(),
      'title': title,
      'body': body,
      'sourceName': sourceName,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      'permission': permission.toJson(),
      'tags': tags.toJson(),
      if (hashtags != null) 'hashtags': hashtags?.toJson(),
      if (photoPath != null) 'photoPath': photoPath,
      'mediaType': mediaType.toJson(),
      if (mediaPath != null) 'mediaPath': mediaPath,
      'isSeeded': isSeeded,
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemoryImpl extends Memory {
  _MemoryImpl({
    int? id,
    required int placeId,
    int? authorProfileId,
    required String authorLabel,
    required _ilezi8hb.MemoryCategory category,
    required _ih6qz9bo.AppLanguage originalLanguage,
    required String title,
    required String body,
    required String sourceName,
    String? sourceUrl,
    _iosf6k9p.MemoryPermission? permission,
    required List<String> tags,
    List<String>? hashtags,
    String? photoPath,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaPath,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         authorProfileId: authorProfileId,
         authorLabel: authorLabel,
         category: category,
         originalLanguage: originalLanguage,
         title: title,
         body: body,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         permission: permission,
         tags: tags,
         hashtags: hashtags,
         photoPath: photoPath,
         mediaType: mediaType,
         mediaPath: mediaPath,
         isSeeded: isSeeded,
         isSample: isSample,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Memory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Memory copyWith({
    Object? id = _Undefined,
    int? placeId,
    Object? authorProfileId = _Undefined,
    String? authorLabel,
    _ilezi8hb.MemoryCategory? category,
    _ih6qz9bo.AppLanguage? originalLanguage,
    String? title,
    String? body,
    String? sourceName,
    Object? sourceUrl = _Undefined,
    _iosf6k9p.MemoryPermission? permission,
    List<String>? tags,
    List<String>? hashtags = const _isc.$UndefinedList<String>(),
    Object? photoPath = _Undefined,
    _ipbantcb.MemoryMediaType? mediaType,
    Object? mediaPath = _Undefined,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  }) {
    return Memory(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      authorProfileId: authorProfileId is int?
          ? authorProfileId
          : this.authorProfileId,
      authorLabel: authorLabel ?? this.authorLabel,
      category: category ?? this.category,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      title: title ?? this.title,
      body: body ?? this.body,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl is String? ? sourceUrl : this.sourceUrl,
      permission: permission ?? this.permission,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      hashtags: hashtags is _isc.UndefinedSentinel
          ? this.hashtags?.map((e0) => e0).toList()
          : hashtags,
      photoPath: photoPath is String? ? photoPath : this.photoPath,
      mediaType: mediaType ?? this.mediaType,
      mediaPath: mediaPath is String? ? mediaPath : this.mediaPath,
      isSeeded: isSeeded ?? this.isSeeded,
      isSample: isSample ?? this.isSample,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
