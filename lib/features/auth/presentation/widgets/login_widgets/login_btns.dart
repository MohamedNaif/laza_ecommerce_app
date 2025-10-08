import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_strings.dart';
import 'package:laza_ecommerce_app/core/storage/cache_helper.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_button.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_toastfication.dart';
// Legacy imports removed: user_data_model.dart and login cubit (not used now)
// Removed legacy LoginCubit usage
import 'package:laza_ecommerce_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class LoginBtns extends StatelessWidget {
  LoginBtns({
    super.key,
    required this.formKey,
    this.loginCubit,
    required this.authCubit,
    required this.countryCodeCallBack,
    required this.phoneController,
    required this.passwordController,
  });

  final GlobalKey<FormState> formKey;
  final dynamic loginCubit; // compatibility; not used
  final AuthCubit authCubit;
  final Function(String) countryCodeCallBack;
  final TextEditingController phoneController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          CustomToast(
            context: context,
            type: ToastificationType.error,
            header: "اسم المستخدم او رقم الهاتف غير صحيح".tr(),
          ).showBottomToast();
        } else if (state is AuthAuthenticated) {
          // In this backend, role is not provided in tokens. Proceed to home on success.
          // Persist tokens for interceptor usage
          AppSharedPreferences.setString(
            value: state.tokens.accessToken,
            key: AppStrings.accessToken,
          );
          AppSharedPreferences.setString(
            value: state.tokens.refreshToken,
            key: AppStrings.refreshToken,
          );
          if (state.tokens.accessToken.isEmpty) {
            CustomToast(
              context: context,
              type: ToastificationType.error,
              header: "اسم المستخدم او رقم الهاتف غير صحيح".tr(),
            ).showBottomToast();
            return;
          } else {
            CustomToast(
              context: context,
              header: "تم تسجيل الدخول بنجاح أهلاً بك".tr(),
            ).showBottomToast();

            // log('==userId=====: ${AppSharedPreferences.getString(key: AppStrings.userId)}');
            // log('==userModel=====: ${AppSharedPreferences.getString(key: AppStrings.userModel)}');
            // log('==areAvailable=====: ${AppSharedPreferences.getString(key: AppStrings.areAvailable)}');
            // log('==areAvailable=====: ${AppSharedPreferences.getString(key: AppStrings.appIndex)}');
            // context.read<BottomNavBarCubit>().updateAppIndex();
            // context.read<BottomNavBarCubit>().updateIndex(0);
            context.go(Routes.home);
          }
        }
      },
      listenWhen: (prev, curr) => true,
      buildWhen: (prev, curr) => true,
      builder: (context, state) {
        return Column(
          children: [
            CustomButton(
              isLoading: state is AuthLoading,
              widget: Text(
                'تسجيل الدخول'.tr(),
                style: AppTextStyles.semiBold16.copyWith(
                  color: AppColors.white,
                ),
              ),
              onTap: () {
                final cc = countryCodeCallBack('+964');

                if (formKey.currentState!.validate()) {
                  // This backend expects email+password; phone UI retained but unused here.
                  authCubit.login(
                    phoneController.text.trim(), // treat as email
                    passwordController.text.trim(),
                  );
                }
              },
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'ليس لديكِ حساب؟'.tr(),
                  style: AppTextStyles.regular14.copyWith(
                    color: AppColors.textSubtle,
                  ),
                ),
                TextButton(
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all<EdgeInsets>(
                      const EdgeInsets.all(0),
                    ),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () {
                    context.push(Routes.createAccount);
                  },
                  child: Text(
                    'إنشاء حساب'.tr(),
                    style: AppTextStyles.regular14.copyWith(
                      color: AppColors.primary1,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        );
      },
    );
  }
}

// Removed legacy checkAppRole logic
