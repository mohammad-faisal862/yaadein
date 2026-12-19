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

abstract class ThenNowPhoto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ThenNowPhoto._({
    this.id,
    required this.placeId,
    required this.thenImage,
    required this.thenYearLabel,
    required this.thenAuthor,
    required this.thenLicence,
    required this.thenSourceUrl,
    this.nowPhotoPath,
    this.nowAuthorNickname,
    bool? permissionConfirmed,
    DateTime? createdAt,
  }) : permissionConfirmed = permissionConfirmed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ThenNowPhoto({
    int? id,
    required int placeId,
    required String thenImage,
    required String thenYearLabel,
    required String thenAuthor,
    required String thenLicence,
    required String thenSourceUrl,
    String? nowPhotoPath,
    String? nowAuthorNickname,
    bool? permissionConfirmed,
    DateTime? createdAt,
  }) = _ThenNowPhotoImpl;

  factory ThenNowPhoto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ThenNowPhoto(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      thenImage: jsonSerialization['thenImage'] as String,
      thenYearLabel: jsonSerialization['thenYearLabel'] as String,
      thenAuthor: jsonSerialization['thenAuthor'] as String,
      thenLicence: jsonSerialization['thenLicence'] as String,
      thenSourceUrl: jsonSerialization['thenSourceUrl'] as String,
      nowPhotoPath: jsonSerialization['nowPhotoPath'] as String?,
      nowAuthorNickname: jsonSerialization['nowAuthorNickname'] as String?,
      permissionConfirmed: jsonSerialization['permissionConfirmed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['permissionConfirmed'],
            ),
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

  String thenImage;

  String thenYearLabel;

  String thenAuthor;

  String thenLicence;

  String thenSourceUrl;

  String? nowPhotoPath;

  String? nowAuthorNickname;

  bool permissionConfirmed;

  DateTime createdAt;

  /// Returns a shallow copy of this [ThenNowPhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ThenNowPhoto copyWith({
    int? id,
    int? placeId,
    String? thenImage,
    String? thenYearLabel,
    String? thenAuthor,
    String? thenLicence,
    String? thenSourceUrl,
    String? nowPhotoPath,
    String? nowAuthorNickname,
    bool? permissionConfirmed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ThenNowPhoto',
      if (id != null) 'id': id,
      'placeId': placeId,
      'thenImage': thenImage,
      'thenYearLabel': thenYearLabel,
      'thenAuthor': thenAuthor,
      'thenLicence': thenLicence,
      'thenSourceUrl': thenSourceUrl,
      if (nowPhotoPath != null) 'nowPhotoPath': nowPhotoPath,
      if (nowAuthorNickname != null) 'nowAuthorNickname': nowAuthorNickname,
      'permissionConfirmed': permissionConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ThenNowPhoto',
      if (id != null) 'id': id,
      'placeId': placeId,
      'thenImage': thenImage,
      'thenYearLabel': thenYearLabel,
      'thenAuthor': thenAuthor,
      'thenLicence': thenLicence,
      'thenSourceUrl': thenSourceUrl,
      if (nowPhotoPath != null) 'nowPhotoPath': nowPhotoPath,
      if (nowAuthorNickname != null) 'nowAuthorNickname': nowAuthorNickname,
      'permissionConfirmed': permissionConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ThenNowPhotoImpl extends ThenNowPhoto {
  _ThenNowPhotoImpl({
    int? id,
    required int placeId,
    required String thenImage,
    required String thenYearLabel,
    required String thenAuthor,
    required String thenLicence,
    required String thenSourceUrl,
    String? nowPhotoPath,
    String? nowAuthorNickname,
    bool? permissionConfirmed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         thenImage: thenImage,
         thenYearLabel: thenYearLabel,
         thenAuthor: thenAuthor,
         thenLicence: thenLicence,
         thenSourceUrl: thenSourceUrl,
         nowPhotoPath: nowPhotoPath,
         nowAuthorNickname: nowAuthorNickname,
         permissionConfirmed: permissionConfirmed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ThenNowPhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ThenNowPhoto copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? thenImage,
    String? thenYearLabel,
    String? thenAuthor,
    String? thenLicence,
    String? thenSourceUrl,
    Object? nowPhotoPath = _Undefined,
    Object? nowAuthorNickname = _Undefined,
    bool? permissionConfirmed,
    DateTime? createdAt,
  }) {
    return ThenNowPhoto(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      thenImage: thenImage ?? this.thenImage,
      thenYearLabel: thenYearLabel ?? this.thenYearLabel,
      thenAuthor: thenAuthor ?? this.thenAuthor,
      thenLicence: thenLicence ?? this.thenLicence,
      thenSourceUrl: thenSourceUrl ?? this.thenSourceUrl,
      nowPhotoPath: nowPhotoPath is String? ? nowPhotoPath : this.nowPhotoPath,
      nowAuthorNickname: nowAuthorNickname is String?
          ? nowAuthorNickname
          : this.nowAuthorNickname,
      permissionConfirmed: permissionConfirmed ?? this.permissionConfirmed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
