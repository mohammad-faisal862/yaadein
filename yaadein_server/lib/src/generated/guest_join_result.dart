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
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:yaadein_server/src/generated/protocol.dart' as _iyfwwji5;
import 'guest_profile.dart' as _iqfxp1s0;

abstract class GuestJoinResult
    implements _is.SerializableModel, _is.ProtocolSerialization {
  GuestJoinResult._({
    required this.authSuccess,
    required this.profile,
  });

  factory GuestJoinResult({
    required _iacs.AuthSuccess authSuccess,
    required _iqfxp1s0.GuestProfile profile,
  }) = _GuestJoinResultImpl;

  factory GuestJoinResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuestJoinResult(
      authSuccess: _iyfwwji5.Protocol().deserialize<_iacs.AuthSuccess>(
        jsonSerialization['authSuccess'],
      ),
      profile: _iyfwwji5.Protocol().deserialize<_iqfxp1s0.GuestProfile>(
        jsonSerialization['profile'],
      ),
    );
  }

  _iacs.AuthSuccess authSuccess;

  _iqfxp1s0.GuestProfile profile;

  /// Returns a shallow copy of this [GuestJoinResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GuestJoinResult copyWith({
    _iacs.AuthSuccess? authSuccess,
    _iqfxp1s0.GuestProfile? profile,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuestJoinResult',
      'authSuccess': authSuccess.toJson(),
      'profile': profile.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuestJoinResult',
      'authSuccess': authSuccess.toJson(),
      'profile': profile.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _GuestJoinResultImpl extends GuestJoinResult {
  _GuestJoinResultImpl({
    required _iacs.AuthSuccess authSuccess,
    required _iqfxp1s0.GuestProfile profile,
  }) : super._(
         authSuccess: authSuccess,
         profile: profile,
       );

  /// Returns a shallow copy of this [GuestJoinResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GuestJoinResult copyWith({
    _iacs.AuthSuccess? authSuccess,
    _iqfxp1s0.GuestProfile? profile,
  }) {
    return GuestJoinResult(
      authSuccess: authSuccess ?? this.authSuccess.copyWith(),
      profile: profile ?? this.profile.copyWith(),
    );
  }
}
