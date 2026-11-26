import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _accountsKey = 'registered_accounts';
  static const String _currentUserEmailKey = 'current_user_email';

  /// Register a new account and automatically log the user in
  static Future<String?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final normalizedEmail = email.trim().toLowerCase();

    final accounts = await _getAllAccounts(prefs);
    if (accounts.containsKey(normalizedEmail)) {
      return 'Email sudah terdaftar. Silakan masuk.';
    }

    accounts[normalizedEmail] = {
      'name': name.trim(),
      'email': normalizedEmail,
      'password': password,
      'location': 'Medan',
      'bio': '',
    };

    await prefs.setString(_accountsKey, jsonEncode(accounts));
    await prefs.setString(_currentUserEmailKey, normalizedEmail);
    return null;
  }

  /// Log in with an existing registered account
  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final normalizedEmail = email.trim().toLowerCase();

    final accounts = await _getAllAccounts(prefs);
    if (!accounts.containsKey(normalizedEmail)) {
      return 'Akun tidak ditemukan. Silakan daftar terlebih dahulu.';
    }

    final user = accounts[normalizedEmail] as Map;
    if (user['password'] != password) {
      return 'Password salah.';
    }

    await prefs.setString(_currentUserEmailKey, normalizedEmail);
    return null;
  }

  /// Get the currently logged-in user's profile data
  static Future getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final currentEmail = prefs.getString(_currentUserEmailKey);
    if (currentEmail == null || currentEmail.isEmpty) return null;

    final accounts = await _getAllAccounts(prefs);
    final user = accounts[currentEmail];
    if (user is Map) {
      return user;
    }
    return null;
  }

  /// Update the current user's profile
  static Future<String?> updateProfile({
    required String name,
    required String email,
    required String location,
    required String bio,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final oldEmail = prefs.getString(_currentUserEmailKey);
    if (oldEmail == null) return 'Sesi pengguna tidak ditemukan.';

    final newEmail = email.trim().toLowerCase();
    final accounts = await _getAllAccounts(prefs);

    if (newEmail != oldEmail && accounts.containsKey(newEmail)) {
      return 'Email baru sudah digunakan akun lain.';
    }

    final existingData = (accounts[oldEmail] as Map?) ?? {};
    final updatedUser = {
      'name': name.trim(),
      'email': newEmail,
      'password': existingData['password'] ?? '',
      'location': location.trim(),
      'bio': bio.trim(),
    };

    if (newEmail != oldEmail) {
      accounts.remove(oldEmail);
    }
    accounts[newEmail] = updatedUser;

    await prefs.setString(_accountsKey, jsonEncode(accounts));
    await prefs.setString(_currentUserEmailKey, newEmail);
    return null;
  }

  /// Clear active session on logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserEmailKey);
  }

  static Future _getAllAccounts(SharedPreferences prefs) async {
    final raw = prefs.getString(_accountsKey);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw);
    if (decoded is Map) {
      return Map.from(decoded);
    }
    return {};
  }
}
