import '../../domain/entities/response/auth_response.dart';
import 'user_model.dart';

class AuthResponseModel extends AuthResponse {
  AuthResponseModel({required UserModel user, required String token})
    : super(user: user, token: token);

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      user: UserModel.fromJson(json['user']),
      token: json['token'],
    );
  }
}
