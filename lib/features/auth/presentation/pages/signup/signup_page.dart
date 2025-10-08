import 'dart:async';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/constants/app_strings.dart';
import 'package:laza_ecommerce_app/core/di/dependency_injection.dart';
import 'package:laza_ecommerce_app/core/storage/cache_helper.dart';
// Removed old params and usecases
import 'package:laza_ecommerce_app/core/widgets/custom_toastfication.dart';
// Removed SignupCubit; using AuthCubit
import 'package:laza_ecommerce_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/widgets/forget_password_widgets/otp_verfication_page_in_forget_password.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/widgets/signup_widgets/signup_form.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final PageController _pageController = PageController();

  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _branchController = TextEditingController();
  final TextEditingController _agentController = TextEditingController();

  String _countryCode = '+964';
  int _currentPage = 0;
  Timer? _timer;
  int _secondsRemaining = 30;
  late AuthCubit authCubit;
  late bool isAgent;

  @override
  void initState() {
    isAgent = AppSharedPreferences.getInt(key: AppStrings.appRole) == 0;
    authCubit = getIt.get<AuthCubit>();
    super.initState();
  }

  void _startResendTimer() {
    _secondsRemaining = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _secondsRemaining--;
        if (_secondsRemaining <= 0) {
          _timer?.cancel();
        }
      });
    });
  }

  void _goToNextPage() {
    _startResendTimer();
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  // removed unused _goToPreviousPage

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    _otpController.dispose();
    _phoneController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => authCubit,
      child: Scaffold(
        body: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Image.asset(AppAssets.logoImage, width: 200, height: 200),
                  // const SizedBox(height: 30),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 750,
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  children: [
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        return SignupForm(
                          branchController: _branchController,
                          agentController: _agentController,
                          isAgent: isAgent,
                          formKey: _formKey,
                          phoneController: _phoneController,
                          nameController: _nameController,
                          passwordController: _passwordController,
                          countryCode: _countryCode,
                          onCountryChanged: (country) {
                            if ("+${country.code}" != _countryCode) {
                              _phoneController.clear();
                            }
                            setState(
                              () =>
                                  _countryCode = '+${country.fullCountryCode}',
                            );
                          },
                          onNext: () {
                            FocusScope.of(context).unfocus();
                            _goToNextPage();
                            _startResendTimer();
                          },
                          onSubmit: () {
                            if (_formKey.currentState!.validate()) {
                              // Map to register API (email/password/first/last)
                              context.read<AuthCubit>().register(
                                email: _phoneController.text.trim(),
                                password: _passwordController.text.trim(),
                                firstName: _nameController.text.trim(),
                                lastName: '',
                              );
                              _goToNextPage();
                            }
                          },
                        );
                      },
                    ),
                    BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        if (state is AuthFailure) {
                          CustomToast(
                            type: ToastificationType.error,
                            context: context,
                            header: state.message,
                          ).showBottomToast();
                        } else if (state is AuthEmailVerified) {
                          context.go(Routes.home);
                        } else if (state is AuthRegistered) {
                          // waiting for OTP step
                        }
                      },
                      builder: (context, state) {
                        final AuthCubit ac = context.read<AuthCubit>();
                        return OtpVerificationPageForgetPassword(
                          isResendLoading: state is AuthLoading,
                          countryCode: _countryCode,
                          controller: _otpController,
                          phoneNumber: _phoneController.text,
                          secondsRemaining: _secondsRemaining,
                          onResendTap: () {
                            ac.resendOtp(email: _phoneController.text.trim());
                          },
                          isLoading: state is AuthLoading,
                          onNext: () {
                            if (_otpController.text.length == 6) {
                              ac.verifyEmail(
                                email: _phoneController.text.trim(),
                                otp: _otpController.text.trim(),
                              );
                            } else {
                              CustomToast(
                                type: ToastificationType.error,
                                context: context,
                                header: 'رمز التحقيق غير صحيح'.tr(),
                              ).showBottomToast();
                            }
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void lisnterMethod(BuildContext context, state) {}
}
