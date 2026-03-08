import 'package:equatable/equatable.dart';

import '../../domain/entities/user.dart';

// NOTE untuk peserta Study Jam:
// File ini menggunakan manual state class (tanpa Freezed)
// agar bisa langsung dijalankan tanpa build_runner.
//
// Di production, gunakan Freezed:
//   @freezed
//   class UserState with _$UserState {
//     const factory UserState.initial() = _Initial;
//     ...
//   }

abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

/// State awal saat Cubit dibuat, sebelum ada aksi
class UserInitial extends UserState {
  const UserInitial();
}

/// Sedang mengambil data (tampilkan shimmer)
class UserLoading extends UserState {
  const UserLoading();
}

/// Data berhasil dimuat
class UserLoaded extends UserState {
  final List<User> users;

  const UserLoaded(this.users);

  @override
  List<Object?> get props => [users];
}

/// Terjadi error
class UserError extends UserState {
  final String message;

  const UserError(this.message);

  @override
  List<Object?> get props => [message];
}
