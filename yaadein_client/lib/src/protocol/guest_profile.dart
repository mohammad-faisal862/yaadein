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
import 'app_language.dart' as _ih6qz9bo;

abstract class GuestProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuestProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    required this.favouriteTags,
    DateTime? createdAt,
  }) : preferredLanguage = preferredLanguage ?? _ih6qz9bo.AppLanguage.en,
       createdAt = createdAt ?? DateTime.now();

  factory GuestProfile({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    required List<String> favouriteTags,
    DateTime? createdAt,
  }) = _GuestProfileImpl;

  factory GuestProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuestProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _ii28pb1d.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      nickname: jsonSerialization['nickname'] as String,
      preferredLanguage: jsonSerialization['preferredLanguage'] == null
          ? null
          : _ih6qz9bo.AppLanguage.fromJson(
              (jsonSerialization['preferredLanguage'] as String),
            ),
      favouriteTags: _ii28pb1d.Protocol().deserialize<List<String>>(
        jsonSerialization['favouriteTags'],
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

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  String nickname;

  _ih6qz9bo.AppLanguage preferredLanguage;

  List<String> favouriteTags;

  DateTime createdAt;

  /// Returns a shallow copy of this [GuestProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuestProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedGuestProfile$authUser(),
    String? nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    List<String>? favouriteTags,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuestProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'nickname': nickname,
      'preferredLanguage': preferredLanguage.toJson(),
      'favouriteTags': favouriteTags.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuestProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'nickname': nickname,
      'preferredLanguage': preferredLanguage.toJson(),
      'favouriteTags': favouriteTags.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedGuestProfile$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedGuestProfile$authUser();
}

class _GuestProfileImpl extends GuestProfile {
  _GuestProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    required List<String> favouriteTags,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         nickname: nickname,
         preferredLanguage: preferredLanguage,
         favouriteTags: favouriteTags,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GuestProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuestProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedGuestProfile$authUser(),
    String? nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    List<String>? favouriteTags,
    DateTime? createdAt,
  }) {
    return GuestProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      nickname: nickname ?? this.nickname,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      favouriteTags:
          favouriteTags ?? this.favouriteTags.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
