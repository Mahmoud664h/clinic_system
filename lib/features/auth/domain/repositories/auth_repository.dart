import 'package:clinic_system/core/errors/failures.dart';
import 'package:clinic_system/features/auth/domain/entities/request/login_request.dart';
import 'package:clinic_system/features/auth/domain/entities/response/auth_response.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponse>> login(LoginRequest loginRequest);
}
