/// User Entity — pure Dart class, tidak bergantung package apapun.
/// Ini adalah representasi bisnis dari seorang user.
class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final String company;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.company,
  });

  /// Inisial nama untuk avatar
  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }
}
