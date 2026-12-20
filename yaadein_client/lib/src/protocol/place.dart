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

abstract class Place
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Place._({
    this.id,
    required this.slug,
    required this.nameEn,
    required this.nameHi,
    required this.nameTe,
    required this.shortDescEn,
    required this.shortDescHi,
    required this.shortDescTe,
    required this.areaLabel,
    required this.latitude,
    required this.longitude,
    required this.tags,
    this.thenImageUrl,
    this.thenYearLabel,
    this.thenSourceName,
    this.thenSourceUrl,
    this.nowImageUrl,
    this.photoAssetPath,
    this.photoAuthor,
    this.photoLicense,
    this.photoSourceUrl,
    bool? isDemoImage,
    bool? isSeeded,
    this.createdByProfileId,
    DateTime? createdAt,
  }) : isDemoImage = isDemoImage ?? true,
       isSeeded = isSeeded ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Place({
    int? id,
    required String slug,
    required String nameEn,
    required String nameHi,
    required String nameTe,
    required String shortDescEn,
    required String shortDescHi,
    required String shortDescTe,
    required String areaLabel,
    required double latitude,
    required double longitude,
    required List<String> tags,
    String? thenImageUrl,
    String? thenYearLabel,
    String? thenSourceName,
    String? thenSourceUrl,
    String? nowImageUrl,
    String? photoAssetPath,
    String? photoAuthor,
    String? photoLicense,
    String? photoSourceUrl,
    bool? isDemoImage,
    bool? isSeeded,
    int? createdByProfileId,
    DateTime? createdAt,
  }) = _PlaceImpl;

  factory Place.fromJson(Map<String, dynamic> jsonSerialization) {
    return Place(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      nameEn: jsonSerialization['nameEn'] as String,
      nameHi: jsonSerialization['nameHi'] as String,
      nameTe: jsonSerialization['nameTe'] as String,
      shortDescEn: jsonSerialization['shortDescEn'] as String,
      shortDescHi: jsonSerialization['shortDescHi'] as String,
      shortDescTe: jsonSerialization['shortDescTe'] as String,
      areaLabel: jsonSerialization['areaLabel'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      tags: _ii28pb1d.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      thenImageUrl: jsonSerialization['thenImageUrl'] as String?,
      thenYearLabel: jsonSerialization['thenYearLabel'] as String?,
      thenSourceName: jsonSerialization['thenSourceName'] as String?,
      thenSourceUrl: jsonSerialization['thenSourceUrl'] as String?,
      nowImageUrl: jsonSerialization['nowImageUrl'] as String?,
      photoAssetPath: jsonSerialization['photoAssetPath'] as String?,
      photoAuthor: jsonSerialization['photoAuthor'] as String?,
      photoLicense: jsonSerialization['photoLicense'] as String?,
      photoSourceUrl: jsonSerialization['photoSourceUrl'] as String?,
      isDemoImage: jsonSerialization['isDemoImage'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemoImage']),
      isSeeded: jsonSerialization['isSeeded'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSeeded']),
      createdByProfileId: jsonSerialization['createdByProfileId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String nameEn;

  String nameHi;

  String nameTe;

  String shortDescEn;

  String shortDescHi;

  String shortDescTe;

  String areaLabel;

  double latitude;

  double longitude;

  List<String> tags;

  String? thenImageUrl;

  String? thenYearLabel;

  String? thenSourceName;

  String? thenSourceUrl;

  String? nowImageUrl;

  String? photoAssetPath;

  String? photoAuthor;

  String? photoLicense;

  String? photoSourceUrl;

  bool isDemoImage;

  bool isSeeded;

  int? createdByProfileId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Place copyWith({
    int? id,
    String? slug,
    String? nameEn,
    String? nameHi,
    String? nameTe,
    String? shortDescEn,
    String? shortDescHi,
    String? shortDescTe,
    String? areaLabel,
    double? latitude,
    double? longitude,
    List<String>? tags,
    String? thenImageUrl,
    String? thenYearLabel,
    String? thenSourceName,
    String? thenSourceUrl,
    String? nowImageUrl,
    String? photoAssetPath,
    String? photoAuthor,
    String? photoLicense,
    String? photoSourceUrl,
    bool? isDemoImage,
    bool? isSeeded,
    int? createdByProfileId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Place',
      if (id != null) 'id': id,
      'slug': slug,
      'nameEn': nameEn,
      'nameHi': nameHi,
      'nameTe': nameTe,
      'shortDescEn': shortDescEn,
      'shortDescHi': shortDescHi,
      'shortDescTe': shortDescTe,
      'areaLabel': areaLabel,
      'latitude': latitude,
      'longitude': longitude,
      'tags': tags.toJson(),
      if (thenImageUrl != null) 'thenImageUrl': thenImageUrl,
      if (thenYearLabel != null) 'thenYearLabel': thenYearLabel,
      if (thenSourceName != null) 'thenSourceName': thenSourceName,
      if (thenSourceUrl != null) 'thenSourceUrl': thenSourceUrl,
      if (nowImageUrl != null) 'nowImageUrl': nowImageUrl,
      if (photoAssetPath != null) 'photoAssetPath': photoAssetPath,
      if (photoAuthor != null) 'photoAuthor': photoAuthor,
      if (photoLicense != null) 'photoLicense': photoLicense,
      if (photoSourceUrl != null) 'photoSourceUrl': photoSourceUrl,
      'isDemoImage': isDemoImage,
      'isSeeded': isSeeded,
      if (createdByProfileId != null) 'createdByProfileId': createdByProfileId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Place',
      if (id != null) 'id': id,
      'slug': slug,
      'nameEn': nameEn,
      'nameHi': nameHi,
      'nameTe': nameTe,
      'shortDescEn': shortDescEn,
      'shortDescHi': shortDescHi,
      'shortDescTe': shortDescTe,
      'areaLabel': areaLabel,
      'latitude': latitude,
      'longitude': longitude,
      'tags': tags.toJson(),
      if (thenImageUrl != null) 'thenImageUrl': thenImageUrl,
      if (thenYearLabel != null) 'thenYearLabel': thenYearLabel,
      if (thenSourceName != null) 'thenSourceName': thenSourceName,
      if (thenSourceUrl != null) 'thenSourceUrl': thenSourceUrl,
      if (nowImageUrl != null) 'nowImageUrl': nowImageUrl,
      if (photoAssetPath != null) 'photoAssetPath': photoAssetPath,
      if (photoAuthor != null) 'photoAuthor': photoAuthor,
      if (photoLicense != null) 'photoLicense': photoLicense,
      if (photoSourceUrl != null) 'photoSourceUrl': photoSourceUrl,
      'isDemoImage': isDemoImage,
      'isSeeded': isSeeded,
      if (createdByProfileId != null) 'createdByProfileId': createdByProfileId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlaceImpl extends Place {
  _PlaceImpl({
    int? id,
    required String slug,
    required String nameEn,
    required String nameHi,
    required String nameTe,
    required String shortDescEn,
    required String shortDescHi,
    required String shortDescTe,
    required String areaLabel,
    required double latitude,
    required double longitude,
    required List<String> tags,
    String? thenImageUrl,
    String? thenYearLabel,
    String? thenSourceName,
    String? thenSourceUrl,
    String? nowImageUrl,
    String? photoAssetPath,
    String? photoAuthor,
    String? photoLicense,
    String? photoSourceUrl,
    bool? isDemoImage,
    bool? isSeeded,
    int? createdByProfileId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         slug: slug,
         nameEn: nameEn,
         nameHi: nameHi,
         nameTe: nameTe,
         shortDescEn: shortDescEn,
         shortDescHi: shortDescHi,
         shortDescTe: shortDescTe,
         areaLabel: areaLabel,
         latitude: latitude,
         longitude: longitude,
         tags: tags,
         thenImageUrl: thenImageUrl,
         thenYearLabel: thenYearLabel,
         thenSourceName: thenSourceName,
         thenSourceUrl: thenSourceUrl,
         nowImageUrl: nowImageUrl,
         photoAssetPath: photoAssetPath,
         photoAuthor: photoAuthor,
         photoLicense: photoLicense,
         photoSourceUrl: photoSourceUrl,
         isDemoImage: isDemoImage,
         isSeeded: isSeeded,
         createdByProfileId: createdByProfileId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Place copyWith({
    Object? id = _Undefined,
    String? slug,
    String? nameEn,
    String? nameHi,
    String? nameTe,
    String? shortDescEn,
    String? shortDescHi,
    String? shortDescTe,
    String? areaLabel,
    double? latitude,
    double? longitude,
    List<String>? tags,
    Object? thenImageUrl = _Undefined,
    Object? thenYearLabel = _Undefined,
    Object? thenSourceName = _Undefined,
    Object? thenSourceUrl = _Undefined,
    Object? nowImageUrl = _Undefined,
    Object? photoAssetPath = _Undefined,
    Object? photoAuthor = _Undefined,
    Object? photoLicense = _Undefined,
    Object? photoSourceUrl = _Undefined,
    bool? isDemoImage,
    bool? isSeeded,
    Object? createdByProfileId = _Undefined,
    DateTime? createdAt,
  }) {
    return Place(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      nameEn: nameEn ?? this.nameEn,
      nameHi: nameHi ?? this.nameHi,
      nameTe: nameTe ?? this.nameTe,
      shortDescEn: shortDescEn ?? this.shortDescEn,
      shortDescHi: shortDescHi ?? this.shortDescHi,
      shortDescTe: shortDescTe ?? this.shortDescTe,
      areaLabel: areaLabel ?? this.areaLabel,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      thenImageUrl: thenImageUrl is String? ? thenImageUrl : this.thenImageUrl,
      thenYearLabel: thenYearLabel is String?
          ? thenYearLabel
          : this.thenYearLabel,
      thenSourceName: thenSourceName is String?
          ? thenSourceName
          : this.thenSourceName,
      thenSourceUrl: thenSourceUrl is String?
          ? thenSourceUrl
          : this.thenSourceUrl,
      nowImageUrl: nowImageUrl is String? ? nowImageUrl : this.nowImageUrl,
      photoAssetPath: photoAssetPath is String?
          ? photoAssetPath
          : this.photoAssetPath,
      photoAuthor: photoAuthor is String? ? photoAuthor : this.photoAuthor,
      photoLicense: photoLicense is String? ? photoLicense : this.photoLicense,
      photoSourceUrl: photoSourceUrl is String?
          ? photoSourceUrl
          : this.photoSourceUrl,
      isDemoImage: isDemoImage ?? this.isDemoImage,
      isSeeded: isSeeded ?? this.isSeeded,
      createdByProfileId: createdByProfileId is int?
          ? createdByProfileId
          : this.createdByProfileId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
