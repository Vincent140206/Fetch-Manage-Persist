abstract class Failure implements Exception {
  final String message;
  final int? statusCode;

  const Failure(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Gagal karena masalah koneksi internet
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Gagal karena server merespons dengan error (4xx / 5xx)
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.statusCode});
}

/// Gagal saat membaca / menulis data lokal
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// User tidak terautentikasi (token expired / tidak ada)
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure()
      : super('Sesi berakhir. Silakan login kembali.');
}
