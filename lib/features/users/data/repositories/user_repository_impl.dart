import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_datasource.dart';
import '../models/user_model.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  /// Cache berlaku selama 10 menit
  static const Duration _cacheDuration = Duration(minutes: 10);

  const UserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<User>> getUsers() async {
    // 1. Cek cache dulu
    final cached = await _getCachedUsers();
    if (cached != null) {
      return cached;
    }

    // 2. Fetch dari API
    final models = await remoteDataSource.getUsers();

    // 3. Simpan ke cache
    await _cacheUsers(models);

    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<User>> refreshUsers() async {
    // Hapus cache, lalu fetch ulang
    await _clearCache();
    return getUsers();
  }

  @override
  Future<User> getUserById(int id) async {
    final model = await remoteDataSource.getUserById(id);
    return model.toEntity();
  }

  // ── Cache Helpers ──────────────────────────────────────────

  Future<List<User>?> _getCachedUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Cek timestamp cache
      final ts = prefs.getInt(StorageKeys.cachedUsersTimestamp);
      if (ts != null) {
        final cacheTime = DateTime.fromMillisecondsSinceEpoch(ts);
        if (DateTime.now().difference(cacheTime) > _cacheDuration) {
          await _clearCache();
          return null; // Cache kadaluarsa
        }
      }

      final raw = prefs.getString(StorageKeys.cachedUsers);
      if (raw == null) return null;

      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((j) => UserModel.fromJson(j as Map<String, dynamic>).toEntity())
          .toList();
    } catch (_) {
      await _clearCache();
      return null;
    }
  }

  Future<void> _cacheUsers(List<UserModel> models) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(models.map((m) => m.toJson()).toList());
    await Future.wait([
      prefs.setString(StorageKeys.cachedUsers, encoded),
      prefs.setInt(
        StorageKeys.cachedUsersTimestamp,
        DateTime.now().millisecondsSinceEpoch,
      ),
    ]);
  }

  Future<void> _clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.remove(StorageKeys.cachedUsers),
      prefs.remove(StorageKeys.cachedUsersTimestamp),
    ]);
  }
}
