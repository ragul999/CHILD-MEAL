import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AuthRepository {
  static const _accountKey = 'child_meal_planner.auth.account';
  static const _sessionKey = 'child_meal_planner.auth.session';

  Future<bool> isAuthenticated() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_sessionKey) ?? false;
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final preferences = await SharedPreferences.getInstance();
    final existing = preferences.getString(_accountKey);

    if (existing != null) {
      throw const AuthException('An account already exists on this device.');
    }

    final salt = _createSalt();
    final account = {
      'email': normalizedEmail,
      'salt': base64Url.encode(salt),
      'passwordHash': _hashPassword(password, salt),
    };
    final saved = await preferences.setString(_accountKey, jsonEncode(account));
    if (!saved) {
      throw const AuthException('The account could not be saved.');
    }
    await _setSession(preferences, true);
  }

  Future<void> login({required String email, required String password}) async {
    final normalizedEmail = email.trim().toLowerCase();
    final preferences = await SharedPreferences.getInstance();
    final stored = preferences.getString(_accountKey);
    if (stored == null) {
      throw const AuthException('No account found. Please register first.');
    }

    final account = jsonDecode(stored) as Map<String, Object?>;
    final savedEmail = account['email'] as String;
    final salt = base64Url.decode(account['salt'] as String);
    final savedHash = account['passwordHash'] as String;

    if (normalizedEmail != savedEmail ||
        _hashPassword(password, salt) != savedHash) {
      throw const AuthException('Email or password is incorrect.');
    }

    await _setSession(preferences, true);
  }

  Future<void> loginDemo() async {
    final preferences = await SharedPreferences.getInstance();
    if (preferences.getString(_accountKey) == null) {
      final salt = _createSalt();
      final account = {
        'email': 'demo@childmeal.local',
        'salt': base64Url.encode(salt),
        'passwordHash': _hashPassword('demo-password', salt),
      };
      final saved = await preferences.setString(
        _accountKey,
        jsonEncode(account),
      );
      if (!saved) {
        throw const AuthException('Demo mode could not be started.');
      }
    }
    await _setSession(preferences, true);
  }

  Future<void> logout() async {
    final preferences = await SharedPreferences.getInstance();
    await _setSession(preferences, false);
  }

  Future<void> _setSession(
    SharedPreferences preferences,
    bool authenticated,
  ) async {
    final saved = await preferences.setBool(_sessionKey, authenticated);
    if (!saved) {
      throw const AuthException('Authentication status could not be saved.');
    }
  }

  List<int> _createSalt() {
    final random = Random.secure();
    return List<int>.generate(16, (_) => random.nextInt(256));
  }

  String _hashPassword(String password, List<int> salt) {
    final bytes = [...salt, ...utf8.encode(password)];
    return sha256.convert(bytes).toString();
  }
}
