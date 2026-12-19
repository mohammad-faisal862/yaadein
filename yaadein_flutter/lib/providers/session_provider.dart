import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../client.dart';

/// Holds the active anonymous guest session, nickname profile, and preferred
/// display language (`EN` / `HI` / `TE`).
class SessionProvider extends ChangeNotifier {
  GuestProfile? _profile;
  AppLanguage _language = AppLanguage.en;
  bool _isBootstrapping = true;
  bool _isSubmitting = false;
  String? _errorMessage;

  GuestProfile? get profile => _profile;
  AppLanguage get language => _language;
  bool get isBootstrapping => _isBootstrapping;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;
  bool get isJoined => client.auth.isAuthenticated && _profile != null;

  Future<void> initialize() async {
    _isBootstrapping = true;
    notifyListeners();

    try {
      await client.auth.initialize(timeout: const Duration(seconds: 4));
      if (client.auth.isAuthenticated) {
        final existing = await client.profile.getMyProfile();
        if (existing != null) {
          _profile = existing;
          _language = existing.preferredLanguage;
        } else {
          // Session token exists without a profile row; reset cleanly.
          await client.auth.signOutDevice();
        }
      }
    } catch (_) {
      // Keep user on Join screen gracefully if backend is still starting.
    } finally {
      _isBootstrapping = false;
      notifyListeners();
    }
  }

  Future<bool> joinWithNickname(String nickname, AppLanguage language) async {
    final cleaned = nickname.trim();
    if (cleaned.length < 2 || cleaned.length > 24) {
      _errorMessage = 'Please enter a nickname between 2 and 24 characters.';
      notifyListeners();
      return false;
    }

    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await client.guestAuth.joinAsGuest(cleaned, language);
      await client.auth.updateSignedInUser(result.authSuccess);
      _profile = result.profile;
      _language = result.profile.preferredLanguage;
      return true;
    } catch (e) {
      _errorMessage = 'Could not join right now. Please try again.';
      debugPrint('joinAsGuest failed: $e');
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (_language == language) return;
    _language = language;
    notifyListeners();

    if (client.auth.isAuthenticated && _profile != null) {
      try {
        _profile = await client.profile.updateLanguage(language);
        notifyListeners();
      } catch (e) {
        debugPrint('updateLanguage failed: $e');
      }
    }
  }

  Future<bool> toggleFavouriteTag(String tag) async {
    final profile = _profile;
    if (!client.auth.isAuthenticated || profile == null) return false;

    final next = List<String>.from(profile.favouriteTags);
    if (next.contains(tag)) {
      next.remove(tag);
    } else {
      next.add(tag);
    }

    // Optimistic update for snappy UI, reverted if server call fails.
    final previous = profile;
    _profile = profile.copyWith(favouriteTags: next);
    notifyListeners();

    try {
      _profile = await client.profile.updateFavouriteTags(next);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('updateFavouriteTags failed: $e');
      _profile = previous;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      await client.auth.signOutDevice();
    } catch (_) {}
    _profile = null;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }
}
