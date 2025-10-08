import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_button.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_text_form_field.dart';

class ResetPasswordPageForgetPassword extends StatefulWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onReset;
  bool isLoading;

  ResetPasswordPageForgetPassword({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.onReset,
    this.isLoading = false,
  });

  @override
  State<ResetPasswordPageForgetPassword> createState() =>
      _ResetPasswordPageForgetPasswordState();
}

class _ResetPasswordPageForgetPasswordState
    extends State<ResetPasswordPageForgetPassword> {
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أنشئ كلمة مرور قوية لحسابك.'.tr(),
                  style: AppTextStyles.semiBold20.copyWith(
                    color: AppColors.neutral800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'أدخل كلمة مرور جديدة لتسجيل الدخول إلى حسابك. ننصح باختيار كلمة مرور قوية مكوّنة من حروف وأرقام.'
                      .tr(),
                  style: AppTextStyles.regular14.copyWith(
                    color: AppColors.neutral500,
                    height: 1.8,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          CustomTextFormField(
            maxLines: 1,

            controller: widget.passwordController,
            obscureText: !_isPasswordVisible,
            hintText: 'كلمة السري'.tr(),
            headerText: 'كلمة السري'.tr(),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.asset(AppAssets.passwordIcon),
            ),
            suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: SvgPicture.asset(
                  _isPasswordVisible
                      ? AppAssets.obsecureIcon
                      : AppAssets.unObsecureIcon,
                ),
              ),
            ),
            validator: (value) =>
                value == null || value.isEmpty || value.trim().isEmpty
                ? 'ادخل كلمة السري'.tr()
                : null,
          ),
          const SizedBox(height: 12),
          CustomTextFormField(
            headerText: 'تأكيد كلمة السري'.tr(),
            maxLines: 1,
            controller: widget.confirmPasswordController,
            obscureText: !_isConfirmPasswordVisible,
            hintText: 'تاكيد كلمة السري'.tr(),

            prefixIcon: Padding(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.asset(AppAssets.passwordIcon),
            ),
            suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: SvgPicture.asset(
                  _isConfirmPasswordVisible
                      ? AppAssets.obsecureIcon
                      : AppAssets.unObsecureIcon,
                ),
              ),
            ),
            validator: (value) =>
                value == null || value.isEmpty || value.trim().isEmpty
                ? 'ادخل كلمة السري'.tr()
                : widget.passwordController.text !=
                      widget.confirmPasswordController.text
                ? 'كلمة المرور وتأكيد كلمة المرور غير متطابقين'.tr()
                : null,
          ),
          const SizedBox(height: 30),
          CustomButton(
            isLoading: widget.isLoading,
            widget: Text(
              'تأكيد وتحديث كلمة المرور'.tr(),
              style: AppTextStyles.semiBold16.copyWith(color: AppColors.white),
            ),
            onTap: widget.onReset,
          ),
        ],
      ),
    );
  }
}
