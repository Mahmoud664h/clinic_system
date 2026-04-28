import 'package:clinic_system/core/localization/app_localizations.dart';
import 'package:clinic_system/core/routing/routes.dart';
import 'package:clinic_system/core/theme/app_text_styles.dart';
import 'package:clinic_system/core/utils/app_snackbar.dart';
import 'package:clinic_system/core/utils/validators.dart';
import 'package:clinic_system/core/widgets/custom_elevated_button.dart';
import 'package:clinic_system/core/widgets/custom_text_form_field.dart';
import 'package:clinic_system/core/widgets/loading_indicator.dart';
import 'package:clinic_system/features/auth/presentation/cubit/login_cubit.dart';
import 'package:clinic_system/features/auth/presentation/cubit/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  late TextEditingController userController;
  late TextEditingController passwordController;
  final _formKey = GlobalKey<FormState>();
  bool showPassword = true;

  @override
  void initState() {
    super.initState();
    userController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    userController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final translateText = AppLocalizations.of(context)!;

    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          context.go(Routes.dashboard);
        }

        if (state is LoginError) {
          if (!context.mounted) return;
          AppSnackbar.showError(context, translateText.invalidCredentials);
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //welcome text
              Text(
                translateText.welcome,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              //welcome text
              Text(
                translateText.loginBody,
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 30),

              //user Field text
              CustomTextFormField(
                enabled: state is! LoginLoading,
                controller: userController,
                labelText: translateText.user,
                validator: (value) =>
                    Validators.user(translateText: translateText, value: value),
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
              ),

              const SizedBox(height: 12),

              //password Field text
              CustomTextFormField(
                enabled: state is! LoginLoading,
                controller: passwordController,
                labelText: translateText.password,
                obscureText: showPassword,
                validator: (value) => Validators.password(
                  translateText: translateText,
                  value: value,
                ),
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                suffixIcon: IconButton(
                  onPressed: () => setState(() => showPassword = !showPassword),
                  icon: showPassword
                      ? const Icon(Icons.visibility_off)
                      : const Icon(Icons.visibility),
                ),
              ),

              const SizedBox(height: 20),
              //login Button
              SizedBox(
                width: double.infinity,
                child: CustomElevatedButton(
                  onPressed: state is LoginLoading ? null : _submit,
                  widget: state is LoginLoading
                      ? LoadingIndicator()
                      : Text(
                          translateText.login,
                          style: AppTextStyles.whiteTitle,
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() == true) {
      context.read<LoginCubit>().login(
        user: userController.text,
        password: passwordController.text,
      );
    }
  }
}
