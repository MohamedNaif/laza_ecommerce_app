import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_button.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_phone_form_field_with_country_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/countries.dart';

class PhoneNumberPageForgetPassword extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onNext;
  final void Function(Country) onCountryChanged;
  final bool isLoading;
  const PhoneNumberPageForgetPassword({
    super.key,
    required this.onNext,
    required this.controller,
    required this.onCountryChanged,
    this.isLoading = false,
  });

  @override
  State<PhoneNumberPageForgetPassword> createState() =>
      _PhoneNumberPageForgetPasswordState();
}

class _PhoneNumberPageForgetPasswordState
    extends State<PhoneNumberPageForgetPassword> {
  late Country country;
  @override
  void initState() {
    country = countries.firstWhere((model) => model.code == 'IQ');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16).copyWith(bottom: 0),
      child: Column(
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'نسيت كلمة المرور؟'.tr(),
                  style: AppTextStyles.bold20.copyWith(
                    color: AppColors.neutral700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'أدخل رقم هاتفك لإرسال رمز التحقق .'.tr(),
                  style: AppTextStyles.regular14.copyWith(
                    color: AppColors.neutral500,
                    height: 1.8,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          PhoneNumberWithCountryPicker(
            backgroundColor: AppColors.neutral100,
            enableHeader: false,
            country: country,
            phoneController: widget.controller,
            changeCountry: widget.onCountryChanged,
          ),
          const SizedBox(height: 30),
          CustomButton(
            isLoading: widget.isLoading,
            widget: Text(
              'إرسال رمز التحقق'.tr(),
              style: AppTextStyles.semiBold16.copyWith(color: AppColors.white),
            ),
            onTap: widget.onNext,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'تذكّرتِ كلمة المرور؟ '.tr(),
                style: AppTextStyles.regular14.copyWith(
                  color: AppColors.textSubtle,
                ),
              ),
              InkWell(
                onTap: () => context.go(Routes.login),
                child: Text(
                  'تسجيل الدخول'.tr(),
                  style: AppTextStyles.regular14.copyWith(
                    color: AppColors.primary600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
