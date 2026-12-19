import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/yaadein_helpers.dart';

/// Authenticated guest profile and preference management.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the currently authenticated visitor's [GuestProfile].
  Future<GuestProfile?> getMyProfile(Session session) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) return null;

    return GuestProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  /// Updates the visitor's preferred display language.
  Future<GuestProfile> updateLanguage(
    Session session,
    AppLanguage language,
  ) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw StateError('Authentication required.');
    }

    final existing = await GuestProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing == null) {
      throw StateError('Guest profile not found for current session.');
    }

    return GuestProfile.db.updateRow(
      session,
      existing.copyWith(preferredLanguage: language),
    );
  }

  /// Updates the visitor's canonical favourite tags.
  Future<GuestProfile> updateFavouriteTags(
    Session session,
    List<String> favouriteTags,
  ) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw StateError('Authentication required.');
    }

    final existing = await GuestProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing == null) {
      throw StateError('Guest profile not found for current session.');
    }

    return GuestProfile.db.updateRow(
      session,
      existing.copyWith(
        favouriteTags: normalizeFavouriteTags(favouriteTags),
      ),
    );
  }
}
