import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce_app/core/di/dependency_injection.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/widgets/login_widgets/login_body.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: Scaffold(body: SafeArea(child: LoginBody())),
    );
  }
}
