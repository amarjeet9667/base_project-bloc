import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/dialogs/dialog_helpers.dart';
import '../../../../core/navigation/route_names.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.loginTitle)),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            DialogHelpers.showLoading(
              context,
              message: 'Logging in...',
            );
            return;
          }

          // Close loading dialog safely
          Navigator.of(context, rootNavigator: true)
              .popUntil((route) => route.isFirst);

          if (state is AuthError) {
            DialogHelpers.showError(
              context,
              title: 'Error',
              message: state.message,
            );
          }

          if (state is AuthAuthenticated) {
            Navigator.pushReplacementNamed(
              context,
              RouteNames.home, // SignaturePad
            );
          }
        },
        builder: (context, state) {
          return const LoginForm();
        },
      ),
    );
  }
}
