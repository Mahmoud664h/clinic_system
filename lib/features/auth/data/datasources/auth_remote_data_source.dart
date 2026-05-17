import 'package:clinic_system/features/auth/data/models/auth_response_model.dart';
import 'package:clinic_system/features/auth/data/models/user_model.dart';
import 'package:clinic_system/features/auth/domain/entities/request/login_request.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthRemoteDataSource {
  Future<AuthResponseModel> login(LoginRequest request) async {
    await Future.delayed(const Duration(seconds: 2));

    if (request.user == "admin" && request.password == "123") {
      return AuthResponseModel(
        user: UserModel(username: request.user ?? ''),
        token: 'fake_token_123',
      );
    } else {
      throw Exception("invalid_credentials");
    }
  }
}
