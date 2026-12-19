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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yaadein_client/src/protocol/protocol.dart' as _ii28pb1d;
import 'guest_profile.dart' as _iqfxp1s0;

abstract class GuestJoinResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuestJoinResult._({
    required this.authSuccess,
    required this.profile,
  });

  factory GuestJoinResult({
    required _iacc.AuthSuccess authSuccess,
    required _iqfxp1s0.GuestProfile profile,
  }) = _GuestJoinResultImpl;

  factory GuestJoinResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuestJoinResult(
      authSuccess: _ii28pb1d.Protocol().deserialize<_iacc.AuthSuccess>(
        jsonSerialization['authSuccess'],
      ),
      profile: _ii28pb1d.Protocol().deserialize<_iqfxp1s0.GuestProfile>(
        jsonSerialization['profile'],
      ),
    );
  }

  _iacc.AuthSuccess authSuccess;

  _iqfxp1s0.GuestProfile profile;

  /// Returns a shallow copy of this [GuestJoinResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuestJoinResult copyWith({
    _iacc.AuthSuccess? authSuccess,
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
    return _isc.SerializationManager.encode(this);
  }
}

class _GuestJoinResultImpl extends GuestJoinResult {
  _GuestJoinResultImpl({
    required _iacc.AuthSuccess authSuccess,
    required _iqfxp1s0.GuestProfile profile,
  }) : super._(
         authSuccess: authSuccess,
         profile: profile,
       );

  /// Returns a shallow copy of this [GuestJoinResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuestJoinResult copyWith({
    _iacc.AuthSuccess? authSuccess,
    _iqfxp1s0.GuestProfile? profile,
  }) {
    return GuestJoinResult(
      authSuccess: authSuccess ?? this.authSuccess.copyWith(),
      profile: profile ?? this.profile.copyWith(),
    );
  }
}
