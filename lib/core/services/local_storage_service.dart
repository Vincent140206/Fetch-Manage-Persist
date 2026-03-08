import 'package:shared_preferences/shared_preferences.dart';

import '../constants/storage_keys.dart';

/// Service wrapper untuk SharedPreferences.
/// Semua akses ke local storage harus melalui class ini.
class LocalStorageService {
  LocalStorageService._();

  // ── TOKEN ─────────────────────────────────────────────────

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.accessToken, token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(StorageKeys.accessToken);
  }

  // ── USER DATA ─────────────────────────────────────────────

  static Future<void> saveUserData({
    required String username,
    required int userId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.setString(StorageKeys.username, username),
      prefs.setInt(StorageKeys.userId, userId),
    ]);
  }

  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(StorageKeys.username);
  }

  static Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(StorageKeys.userId);
  }

  // ── THEME ─────────────────────────────────────────────────

  static Future<void> saveTheme(String theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.appTheme, theme);
  }

  static Future<String> getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(StorageKeys.appTheme) ?? 'light';
  }

  // ── ONBOARDING ────────────────────────────────────────────

  static Future<void> setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(StorageKeys.hasSeenOnboarding, true);
  }

  static Future<bool> hasSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(StorageKeys.hasSeenOnboarding) ?? false;
  }

  // ── CLEAR ─────────────────────────────────────────────────

  /// Hapus hanya data sesi (token, user) — untuk logout
  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.remove(StorageKeys.accessToken),
      prefs.remove(StorageKeys.username),
      prefs.remove(StorageKeys.userId),
    ]);
  }

  /// Hapus semua data (factory reset)
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
