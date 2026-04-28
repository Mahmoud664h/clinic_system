import 'package:clinic_system/features/auth/domain/entities/response/user.dart';

class UserModel extends User {
  UserModel({required String username}) : super(username: username);

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(username: json['username']);
  }

  Map<String, dynamic> toJson() {
    return {'username': username};
  }
}
