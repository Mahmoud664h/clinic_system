import 'package:clinic_system/features/auth/domain/entities/request/login_request.dart';
import 'package:clinic_system/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;

  LoginCubit(this.loginUseCase) : super(LoginInitial());

  Future<void> login({required String user, required String password}) async {
    emit(LoginLoading());
    try {
      var loginRequest = LoginRequest(user: user, password: password);
      var response = await loginUseCase.invoke(loginRequest);
      emit(LoginSuccess(authResponse: response));
    } catch (e) {
      emit(LoginError("invalid_credentials"));
    }
  }
}
