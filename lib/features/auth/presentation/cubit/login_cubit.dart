import 'package:clinic_system/features/auth/domain/entities/request/login_request.dart';
import 'package:clinic_system/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;

  LoginCubit(this.loginUseCase) : super(LoginInitial());

  Future<void> login({required String user, required String password}) async {
    emit(LoginLoading());

    var loginRequest = LoginRequest(user: user, password: password);

    var result = await loginUseCase.invoke(loginRequest);

    result.fold(
      (failure) {
        emit(LoginError(failure.message));
      },
      (success) {
        emit(LoginSuccess(authResponse: success));
      },
    );
  }
}
