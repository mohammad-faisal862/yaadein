import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/anonymous.dart';

import '../generated/protocol.dart';

/// Anonymous nickname-only entry endpoint. No email or password required.
///
/// This is the only intentionally unauthenticated app endpoint: it creates a
/// rate-limited anonymous [AuthUser] via Serverpod's built-in [AnonymousIdp]
/// and attaches a [GuestProfile] with the visitor's chosen nickname.
class GuestAuthEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  /// Creates a new anonymous guest account and returns its JWT session plus
  /// profile in a single round-trip.
  Future<GuestJoinResult> joinAsGuest(
    Session session,
    String nickname,
    AppLanguage language,
  ) async {
    final cleanedNickname = nickname.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (cleanedNickname.length < 2 || cleanedNickname.length > 24) {
      throw ArgumentError(
        'Nickname must be between 2 and 24 characters.',
      );
    }

    return session.db.transaction((tx) async {
      final authSuccess = await AuthServices.instance.anonymousIdp.login(
        session,
        transaction: tx,
      );

      final profile = await GuestProfile.db.insertRow(
        session,
        GuestProfile(
          authUserId: authSuccess.authUserId,
          nickname: cleanedNickname,
          preferredLanguage: language,
          favouriteTags: const <String>[],
        ),
        transaction: tx,
      );

      return GuestJoinResult(
        authSuccess: authSuccess,
        profile: profile,
      );
    });
  }
}
