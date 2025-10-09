import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_button.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_text_form_field.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/cubit/auth_cubit.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: SignUpBody()));
  }
}

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  // Form key for validation
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Text editing controllers for each field
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // State for password visibility
  bool _isPasswordObscured = true;

  @override
  void dispose() {
    // Dispose all controllers to prevent memory leaks
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Handles the sign-up submission logic
  void _submitSignUp() {
    // First, validate the form
    if (_formKey.currentState?.validate() ?? false) {
      // If valid, call the AuthCubit to perform sign-up
      context.read<AuthCubit>().register(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const EdgeInsets horizontalPadding = EdgeInsets.symmetric(horizontal: 16.0);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 50),
            _buildLogo(),
            const SizedBox(height: 50),
            Padding(padding: horizontalPadding, child: _buildWelcomeHeader()),
            const SizedBox(height: 20),
            Padding(padding: horizontalPadding, child: _buildFirstNameField()),
            const SizedBox(height: 16),
            Padding(padding: horizontalPadding, child: _buildLastNameField()),
            const SizedBox(height: 16),
            Padding(padding: horizontalPadding, child: _buildEmailField()),
            const SizedBox(height: 16),
            Padding(padding: horizontalPadding, child: _buildPasswordField()),
            const SizedBox(height: 30),
            Padding(padding: horizontalPadding, child: _buildSignUpButton()),
            _buildSignInRedirect(),
          ],
        ),
      ),
    );
  }

  /// Builds the main logo widget.
  Widget _buildLogo() {
    return SvgPicture.asset(
      AppAssets.logo,
      colorFilter: const ColorFilter.mode(AppColors.primary1, BlendMode.srcIn),
      width: 220,
    );
  }

  /// Builds the "Create Account" header text.
  Widget _buildWelcomeHeader() {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        'إنشاء حساب 👋',
        style: AppTextStyles.bold20.copyWith(color: AppColors.textMain),
      ),
    );
  }

  /// Builds the first name input form field.
  Widget _buildFirstNameField() {
    return CustomTextFormField(
      obscureText: false,
      controller: _firstNameController,
      headerText: 'الاسم الأول',
      hintText: 'ادخل الاسم الأول',
      prefixIcon: _buildSvgIcon(
        AppAssets.profileIcon,
      ), // Assuming you have a profile icon
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'يرجى إدخال الاسم الأول';
        }
        return null;
      },
    );
  }

  /// Builds the last name input form field.
  Widget _buildLastNameField() {
    return CustomTextFormField(
      obscureText: false,
      controller: _lastNameController,
      headerText: 'الاسم الأخير',
      hintText: 'ادخل الاسم الأخير',
      prefixIcon: _buildSvgIcon(AppAssets.profileIcon), // Reusing profile icon
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'يرجى إدخال الاسم الأخير';
        }
        return null;
      },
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
          colorFilter: const ColorFilter.mode(
            AppColors.textMain,
            BlendMode.srcIn,
          ),
        ),
        onPressed: () {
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

  /// Builds the main sign-up button.
  Widget _buildSignUpButton() {
    return CustomButton(onTap: _submitSignUp, text: 'إنشاء حساب');
  }

  /// Builds the text button to redirect users to the sign-in page.
  Widget _buildSignInRedirect() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'لديك حساب بالفعل؟',
          style: AppTextStyles.regular14.copyWith(color: AppColors.textSubtle),
        ),
        TextButton(
          onPressed: () => context.go(Routes.login), // Navigate to login screen
          child: Text(
            'تسجيل الدخول',
            style: AppTextStyles.regular14.copyWith(color: AppColors.primary1),
          ),
        ),
      ],
    );
  }

  /// Helper method to create consistently styled SVG icons.
  Widget _buildSvgIcon(String assetName) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: SvgPicture.asset(
        assetName,
        colorFilter: const ColorFilter.mode(
          AppColors.textMain,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
