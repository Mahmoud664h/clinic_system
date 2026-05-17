import 'package:clinic_system/core/errors/failures.dart';
import 'package:clinic_system/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:clinic_system/features/auth/domain/entities/request/login_request.dart';
import 'package:clinic_system/features/auth/domain/entities/response/auth_response.dart';
import 'package:clinic_system/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, AuthResponse>> login(LoginRequest request) async {
    try {
      final result = await remoteDataSource.login(request);

      return Right(result); //✔️ success
    } catch (e) {
      if (e.toString().contains("invalid_credentials")) {
        return Left(ServerFailure("invalid_credentials"));
      } else if (e.toString().contains("SocketException")) {
        return Left(NetworkFailure("no_internet"));
      } else {
        return Left(ServerFailure("unknown_error"));
      }
    }
  }
}
