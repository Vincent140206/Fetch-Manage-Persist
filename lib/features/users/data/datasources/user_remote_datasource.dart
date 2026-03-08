import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failures.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
  Future<UserModel> getUserById(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;

  const UserRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await dio.get(ApiConstants.usersEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = response.data as List<dynamic>;
        return jsonList
            .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }

      throw ServerFailure(
        'Unexpected status: ${response.statusCode}',
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<UserModel> getUserById(int id) async {
    try {
      final response = await dio.get('${ApiConstants.usersEndpoint}/$id');

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data as Map<String, dynamic>);
      }

      throw const ServerFailure('User tidak ditemukan', statusCode: 404);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Failure _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure(
          'Koneksi timeout. Periksa internet kamu dan coba lagi.',
        );
      case DioExceptionType.connectionError:
        return const NetworkFailure(
          'Tidak ada koneksi internet.',
        );
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        if (code == 401) return const UnauthorizedFailure();
        if (code == 404) return const ServerFailure('Data tidak ditemukan (404).', statusCode: 404);
        if (code != null && code >= 500) {
          return ServerFailure('Server error ($code). Coba lagi nanti.', statusCode: code);
        }
        return ServerFailure('Request gagal: $code', statusCode: code);
      default:
        return ServerFailure('Terjadi kesalahan: ${e.message}');
    }
  }
}
