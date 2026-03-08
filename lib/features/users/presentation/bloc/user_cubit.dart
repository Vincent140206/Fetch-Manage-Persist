import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/user_repository.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepository _repository;

  UserCubit({required UserRepository repository})
      : _repository = repository,
        super(const UserInitial());

  /// Ambil data user (dari cache atau API)
  Future<void> fetchUsers() async {
    emit(const UserLoading());

    try {
      final users = await _repository.getUsers();
      emit(UserLoaded(users));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  /// Paksa refresh dari API (abaikan cache)
  Future<void> refreshUsers() async {
    emit(const UserLoading());

    try {
      final users = await _repository.refreshUsers();
      emit(UserLoaded(users));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}
