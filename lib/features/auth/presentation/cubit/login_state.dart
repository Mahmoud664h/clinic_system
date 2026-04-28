import 'package:clinic_system/features/auth/domain/entities/response/auth_response.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  AuthResponse authResponse;
  LoginSuccess({required this.authResponse});
}

class LoginError extends LoginState {
  final String message;
  LoginError(this.message);
}
