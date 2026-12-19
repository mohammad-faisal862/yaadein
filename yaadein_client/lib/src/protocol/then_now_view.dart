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
import 'then_now_photo.dart' as _ij1xb10o;

abstract class ThenNowView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ThenNowView._({
    required this.photo,
    this.nowPhotoUrl,
  });

  factory ThenNowView({
    required _ij1xb10o.ThenNowPhoto photo,
    String? nowPhotoUrl,
  }) = _ThenNowViewImpl;

  factory ThenNowView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ThenNowView(
      photo: _ii28pb1d.Protocol().deserialize<_ij1xb10o.ThenNowPhoto>(
        jsonSerialization['photo'],
      ),
      nowPhotoUrl: jsonSerialization['nowPhotoUrl'] as String?,
    );
  }

  _ij1xb10o.ThenNowPhoto photo;

  String? nowPhotoUrl;

  /// Returns a shallow copy of this [ThenNowView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ThenNowView copyWith({
    _ij1xb10o.ThenNowPhoto? photo,
    String? nowPhotoUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ThenNowView',
      'photo': photo.toJson(),
      if (nowPhotoUrl != null) 'nowPhotoUrl': nowPhotoUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ThenNowView',
      'photo': photo.toJsonForProtocol(),
      if (nowPhotoUrl != null) 'nowPhotoUrl': nowPhotoUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ThenNowViewImpl extends ThenNowView {
  _ThenNowViewImpl({
    required _ij1xb10o.ThenNowPhoto photo,
    String? nowPhotoUrl,
  }) : super._(
         photo: photo,
         nowPhotoUrl: nowPhotoUrl,
       );

  /// Returns a shallow copy of this [ThenNowView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ThenNowView copyWith({
    _ij1xb10o.ThenNowPhoto? photo,
    Object? nowPhotoUrl = _Undefined,
  }) {
    return ThenNowView(
      photo: photo ?? this.photo.copyWith(),
      nowPhotoUrl: nowPhotoUrl is String? ? nowPhotoUrl : this.nowPhotoUrl,
    );
  }
}
