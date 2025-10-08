import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_button.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_pagnation_loading.dart';
import 'package:pinput/pinput.dart';

class OtpVerificationPageForgetPassword extends StatefulWidget {
  final TextEditingController controller;
  final String phoneNumber;
  final int secondsRemaining;
  final VoidCallback onResendTap;
  final VoidCallback onNext;
  bool isLoading;
  bool isResendLoading;
  final String countryCode;

  OtpVerificationPageForgetPassword({
    super.key,
    required this.controller,
    required this.phoneNumber,
    required this.secondsRemaining,
    required this.onResendTap,
    required this.onNext,
    required this.countryCode,
    this.isLoading = false,
    this.isResendLoading = false,
  });

  @override
  State<OtpVerificationPageForgetPassword> createState() =>
      _OtpVerificationPageForgetPasswordState();
}

class _OtpVerificationPageForgetPasswordState
    extends State<OtpVerificationPageForgetPassword> {
  final FocusNode pinFocusNode = FocusNode();
  bool _didRequestFocus = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didRequestFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        pinFocusNode.requestFocus();
      });
      _didRequestFocus = true;
    }
  }

  @override
  void dispose() {
    pinFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: AppTextStyles.regular20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.neutral200,
      ),
    );

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusScope.of(context).unfocus(),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'أدخل رمز التحقق'.tr(),
              style: AppTextStyles.bold20.copyWith(color: AppColors.neutral800),
            ),
            const SizedBox(height: 4),
            Text.rich(
              TextSpan(
                text: 'تم إرسال رمز مكوّن من 6 أرقام إلى رقمك المسجل.'.tr(),
                children: [],
              ),
              style: AppTextStyles.regular14.copyWith(
                color: AppColors.textSubtle,
                height: 1.8,
              ),
            ),
            const SizedBox(height: 8),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                '${widget.countryCode}${widget.phoneNumber}',
                style: AppTextStyles.semiBold14.copyWith(
                  color: AppColors.primary1,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Align(
              alignment: Alignment.center,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Pinput(
                  focusNode: pinFocusNode,
                  autofocus: true,
                  controller: widget.controller,
                  length: 6,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration?.copyWith(
                      color: AppColors.primary50,
                      border: Border.all(color: AppColors.primary200),
                    ),
                  ),
                  submittedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration?.copyWith(
                      color: AppColors.primary100,
                      border: Border.all(color: AppColors.primary600),
                    ),
                  ),
                  onCompleted: (pin) {
                    widget.onNext();
                  },
                ),
              ),
            ),
            const SizedBox(height: 30),
            CustomButton(
              isLoading: widget.isLoading,
              widget: Text(
                'تحقّق من الرمز'.tr(),
                style: AppTextStyles.semiBold16.copyWith(
                  color: AppColors.white,
                ),
              ),
              onTap: widget.onNext,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  ''.tr(),
                  style: AppTextStyles.regular14.copyWith(
                    color: AppColors.neutral500,
                  ),
                ),
                widget.isResendLoading
                    ? CustomPagnationLoading()
                    : InkWell(
                        onTap: widget.secondsRemaining > 0
                            ? null
                            : widget.onResendTap,
                        child: widget.secondsRemaining > 0
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "يمكنك إعادة إرسال الرمز خلال".tr(),
                                    style: AppTextStyles.regular14.copyWith(
                                      color: AppColors.textSubtle,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${widget.secondsRemaining}',
                                    style: AppTextStyles.regular14.copyWith(
                                      color: AppColors.primary600,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "ثانية".tr(),
                                    style: AppTextStyles.regular14.copyWith(
                                      color: AppColors.neutral500,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                '  ارسال مره اخري'.tr(),
                                style: AppTextStyles.regular14.copyWith(
                                  color: AppColors.primary1,
                                ),
                              ),
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
