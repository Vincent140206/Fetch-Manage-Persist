import '../entities/user.dart';

/// Kontrak / interface untuk UserRepository.
/// Cubit hanya bergantung pada interface ini,
/// bukan pada implementasi konkret.
abstract class UserRepository {
  /// Ambil semua user (cek cache dulu, lalu API jika perlu)
  Future<List<User>> getUsers();

  /// Paksa refresh dari API, abaikan cache
  Future<List<User>> refreshUsers();

  /// Ambil user berdasarkan ID
  Future<User> getUserById(int id);
}
