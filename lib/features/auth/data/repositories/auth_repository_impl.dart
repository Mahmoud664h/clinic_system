import 'package:clinic_system/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:clinic_system/features/auth/domain/entities/request/login_request.dart';
import 'package:clinic_system/features/auth/domain/entities/response/auth_response.dart';
import 'package:clinic_system/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<AuthResponse> login(LoginRequest request) async {
    final result = await remoteDataSource.login(request);

    return result; // Model → Entity
  }
}
