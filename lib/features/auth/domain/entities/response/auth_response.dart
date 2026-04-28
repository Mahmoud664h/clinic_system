import 'package:clinic_system/features/auth/domain/entities/response/user.dart';

class AuthResponse {
  User? user;
  String? token;

  AuthResponse({required this.user, required this.token});
}
