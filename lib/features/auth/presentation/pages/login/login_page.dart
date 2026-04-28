import 'package:clinic_system/core/widgets/responsive_layout.dart';
import 'package:clinic_system/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:clinic_system/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:clinic_system/features/auth/domain/usecases/login_usecase.dart';
import 'package:clinic_system/features/auth/presentation/cubit/login_cubit.dart';
import 'package:clinic_system/features/auth/presentation/pages/login/desktop/desktop_login_view.dart';
import 'package:clinic_system/features/auth/presentation/pages/login/mobile/mobile_login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          LoginCubit(LoginUseCase(AuthRepositoryImpl(AuthRemoteDataSource()))),
      child: const ResponsiveLayout(
        mobile: MobileLoginView(),
        desktop: DesktopLoginView(),
      ),
    );
  }
}
