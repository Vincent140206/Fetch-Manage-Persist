import '../../domain/entities/user.dart';

// NOTE untuk peserta Study Jam:
// File ini menggunakan manual parsing (tanpa code generation)
// agar bisa langsung dijalankan tanpa perlu build_runner.
//
// Di production, gunakan Freezed + json_serializable:
//   @freezed
//   class UserModel with _$UserModel { ... }
//   factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

class UserModel {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final Map<String, dynamic> company;

  const UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.company,
  });

  /// Parse dari JSON (response API)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      website: json['website'] as String,
      company: json['company'] as Map<String, dynamic>? ?? {},
    );
  }

  /// Konversi ke JSON (untuk cache)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'phone': phone,
      'website': website,
      'company': company,
    };
  }

  /// Konversi Model → Entity (Domain Layer)
  User toEntity() {
    return User(
      id: id,
      name: name,
      email: email,
      phone: phone,
      website: website,
      company: company['name'] as String? ?? '',
    );
  }
}
