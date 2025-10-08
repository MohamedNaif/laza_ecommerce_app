import 'dart:async';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/di/dependency_injection.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_dialog_card.dart'
    show CustomDialog;
import 'package:laza_ecommerce_app/core/widgets/custom_toastfication.dart';
// Removed legacy usecases and cubit; using AuthCubit
import 'package:laza_ecommerce_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/widgets/forget_password_widgets/otp_verfication_page_in_forget_password.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/widgets/forget_password_widgets/phone_number_page_view_in_forget_password.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/widgets/forget_password_widgets/reset_password_page_in_forget_password.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final PageController _pageController = PageController();

  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  int _currentPage = 0;
  Timer? _timer;
  int _secondsRemaining = 30;
  String _countryCode = '+964';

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
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToPreviousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    _phoneController.dispose();
    _otpController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: Scaffold(
        drawerEnableOpenDragGesture: false,
        body: Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: 50)),
                SliverToBoxAdapter(
                  child: Image.asset(
                    AppAssets.logoImage,
                    width: 220,
                    height: 200,
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 50)),
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: SizedBox(
                    height: 500,
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      onPageChanged: (index) {
                        setState(() => _currentPage = index);
                      },
                      children: [
                        BlocConsumer<AuthCubit, AuthState>(
                          listener: (context, state) {
                            if (state is AuthFailure) {
                              CustomToast(
                                type: ToastificationType.error,
                                context: context,
                                header: state.message,
                              ).showBottomToast();
                            } else if (state is AuthOtpResent) {
                              _startResendTimer();
                            }
                          },
                          buildWhen: (prev, curr) => true,
                          builder: (context, state) {
                            return PhoneNumberPageForgetPassword(
                              onCountryChanged: (country) {
                                if ("+${country.code}" != _countryCode) {
                                  _phoneController.clear();
                                }
                                setState(
                                  () => _countryCode =
                                      '+${country.fullCountryCode}',
                                );
                              },
                              controller: _phoneController,
                              onNext: () {
                                if (_phoneController.text.isNotEmpty) {
                                  context.read<AuthCubit>().resendOtp(
                                    email: _phoneController.text.trim(),
                                  );
                                  _startResendTimer();
                                  _goToNextPage();
                                } else {
                                  CustomToast(
                                    type: ToastificationType.error,
                                    context: context,
                                    header: 'ادخل رقم الهاتف'.tr(),
                                  ).showBottomToast();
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
                            } else if (state is AuthOtpValidated) {
                              _goToNextPage();
                            }
                          },
                          builder: (context, state) {
                            return OtpVerificationPageForgetPassword(
                              isResendLoading: state is AuthLoading,
                              countryCode: _countryCode,
                              controller: _otpController,
                              phoneNumber: _phoneController.text,
                              secondsRemaining: _secondsRemaining,
                              onResendTap: () {
                                context.read<AuthCubit>().resendOtp(
                                  email: _phoneController.text.trim(),
                                );
                              },
                              isLoading: state is AuthLoading,
                              onNext: () {
                                if (_otpController.text.length == 6) {
                                  context.read<AuthCubit>().validateOtp(
                                    email: _phoneController.text.trim(),
                                    otp: _otpController.text.trim(),
                                  );
                                } else {
                                  CustomToast(
                                    type: ToastificationType.error,
                                    context: context,
                                    header: 'ادخل رمز التحقيق الصحيح'.tr(),
                                  ).showBottomToast();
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
                            } else if (state is AuthPasswordReset) {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return CustomDialog(
                                    titleText: 'تم تغيير كلمه السر بنجاح'.tr(),
                                    confirmationText: 'يرجي تسجيل الدخول'.tr(),
                                    buttonText: 'تسجيل الدخول الان'.tr(),
                                    onSubmitTap: () {
                                      context.pop();
                                      context.go(Routes.login);
                                    },
                                  );
                                },
                              );
                            }
                          },
                          builder: (context, state) {
                            return ResetPasswordPageForgetPassword(
                              isLoading: state is AuthLoading,
                              passwordController: _passwordController,
                              confirmPasswordController:
                                  _confirmPasswordController,
                              onReset: () {
                                if (_passwordController.text.isNotEmpty &&
                                    _passwordController.text ==
                                        _confirmPasswordController.text) {
                                  context.read<AuthCubit>().resetPassword(
                                    email: _phoneController.text.trim(),
                                    otp: _otpController.text.trim(),
                                    newPassword: _passwordController.text
                                        .trim(),
                                  );
                                } else {
                                  CustomToast(
                                    type: ToastificationType.error,
                                    context: context,
                                    header: 'الرقم السري غير متطابق'.tr(),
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
            _currentPage == 0
                ? SizedBox.shrink()
                : Positioned(
                    right: 10,
                    top: 50,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(50),
                      onTap: _goToPreviousPage,
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.5),
                        ),
                        child: RotatedBox(
                          quarterTurns: 2,
                          child: SvgPicture.asset(
                            AppAssets.leftArrowIcon,
                            height: 30,
                            width: 30,
                            fit: BoxFit.scaleDown,
                            colorFilter: ColorFilter.mode(
                              AppColors.neutral900,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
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
