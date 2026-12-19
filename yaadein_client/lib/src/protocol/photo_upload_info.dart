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

abstract class PhotoUploadInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PhotoUploadInfo._({
    required this.uploadDescription,
    required this.path,
  });

  factory PhotoUploadInfo({
    required String uploadDescription,
    required String path,
  }) = _PhotoUploadInfoImpl;

  factory PhotoUploadInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return PhotoUploadInfo(
      uploadDescription: jsonSerialization['uploadDescription'] as String,
      path: jsonSerialization['path'] as String,
    );
  }

  String uploadDescription;

  String path;

  /// Returns a shallow copy of this [PhotoUploadInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PhotoUploadInfo copyWith({
    String? uploadDescription,
    String? path,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PhotoUploadInfo',
      'uploadDescription': uploadDescription,
      'path': path,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PhotoUploadInfo',
      'uploadDescription': uploadDescription,
      'path': path,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PhotoUploadInfoImpl extends PhotoUploadInfo {
  _PhotoUploadInfoImpl({
    required String uploadDescription,
    required String path,
  }) : super._(
         uploadDescription: uploadDescription,
         path: path,
       );

  /// Returns a shallow copy of this [PhotoUploadInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PhotoUploadInfo copyWith({
    String? uploadDescription,
    String? path,
  }) {
    return PhotoUploadInfo(
      uploadDescription: uploadDescription ?? this.uploadDescription,
      path: path ?? this.path,
    );
  }
}
