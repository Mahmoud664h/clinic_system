import 'package:clinic_system/features/auth/domain/entities/request/login_request.dart';
import 'package:clinic_system/features/auth/domain/entities/response/auth_response.dart';
import 'package:clinic_system/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository authRepository;

  LoginUseCase(this.authRepository);

  Future<AuthResponse> invoke(LoginRequest loginRequest) {
    return authRepository.login(loginRequest);
  }
}
