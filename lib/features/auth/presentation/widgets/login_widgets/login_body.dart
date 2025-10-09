import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_text_form_field.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/widgets/login_widgets/login_btns.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  // Keys and controllers should be final as they are not reassigned.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // State for password visibility is now part of the Widget's State.
  bool _isPasswordObscured = true;

  @override
  void dispose() {
    // Always dispose controllers to free up resources and prevent memory leaks.
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Define padding as a constant for consistency and cleaner code.
    const EdgeInsets horizontalPadding = EdgeInsets.symmetric(horizontal: 16.0);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(
        bottom: 20,
      ), // Prevents content from sticking to the keyboard
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 50),
            _buildLogo(),
            const SizedBox(height: 80),
            Padding(padding: horizontalPadding, child: _buildWelcomeHeader()),
            const SizedBox(height: 20),
            Padding(padding: horizontalPadding, child: _buildEmailField()),
            const SizedBox(height: 16),
            Padding(padding: horizontalPadding, child: _buildPasswordField()),

            const SizedBox(height: 20),
            Padding(
              padding: horizontalPadding,
              child: LoginBtns(
                formKey: _formKey,
                authCubit: context
                    .read<AuthCubit>(), // Pass cubit instance directly
                emailController: _emailController,
                passwordController: _passwordController,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the main logo widget.
  Widget _buildLogo() {
    return SvgPicture.asset(
      AppAssets.logo,
      colorFilter: ColorFilter.mode(AppColors.primary1, BlendMode.srcIn),
      width: 220,
    );
  }

  /// Builds the "Welcome back" header text.
  Widget _buildWelcomeHeader() {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        'مرحبًا بك مرة أخرى 👋',
        style: AppTextStyles.bold20.copyWith(color: AppColors.textMain),
      ),
    );
  }

  /// Builds the email input form field.
  Widget _buildEmailField() {
    return CustomTextFormField(
      obscureText: false,
      controller: _emailController,
      headerText: 'الايميل',
      keyboardType: TextInputType.emailAddress,
      hintText: 'ادخل الايميل',
      prefixIcon: _buildSvgIcon(AppAssets.emailIcon),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'يرجي ادخل الايميل';
        }
        // Optional: Add more robust email validation
        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
        if (!emailRegex.hasMatch(value)) {
          return 'صيغة الايميل غير صحيحة';
        }
        return null;
      },
    );
  }

  /// Builds the password input form field with a visibility toggle.
  Widget _buildPasswordField() {
    return CustomTextFormField(
      controller: _passwordController,
      headerText: "كلمة السر",
      obscureText: _isPasswordObscured,
      hintText: 'ادخل الرقم السري',
      prefixIcon: _buildSvgIcon(AppAssets.passwordIcon),
      suffixIcon: IconButton(
        icon: SvgPicture.asset(
          _isPasswordObscured
              ? AppAssets.obsecureIcon
              : AppAssets.unObsecureIcon,
        ),
        onPressed: () {
          // Toggling the state variable within setState triggers a rebuild.
          setState(() {
            _isPasswordObscured = !_isPasswordObscured;
          });
        },
      ),
      maxLines: 1,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'يرجي ادخل الرقم السري';
        }
        if (value.length < 6) {
          return 'كلمة السر يجب ان تكون 6 احرف علي الاقل';
        }
        return null;
      },
    );
  }

  /// Helper method to create consistently styled SVG icons for text fields.
  Widget _buildSvgIcon(String assetName) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: SvgPicture.asset(
        assetName,
        colorFilter: ColorFilter.mode(AppColors.textMain, BlendMode.srcIn),
      ),
    );
  }
}
