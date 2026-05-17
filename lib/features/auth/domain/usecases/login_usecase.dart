import 'package:clinic_system/core/errors/failures.dart';
import 'package:clinic_system/features/auth/domain/entities/request/login_request.dart';
import 'package:clinic_system/features/auth/domain/entities/response/auth_response.dart';
import 'package:clinic_system/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoginUseCase {
  final AuthRepository authRepository;

  LoginUseCase(this.authRepository);

  Future<Either<Failure, AuthResponse>> invoke(LoginRequest loginRequest) {
    return authRepository.login(loginRequest);
  }
}
