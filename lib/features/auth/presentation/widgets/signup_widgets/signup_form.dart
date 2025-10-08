import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_button.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_drop_bttn.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_phone_form_field_with_country_picker.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_text_form_field.dart';
// Removed legacy SignupCubit usage; using local state + AuthCubit in page
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/countries.dart';

class SignupForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController phoneController;
  final TextEditingController nameController;
  final TextEditingController passwordController;
  final String countryCode;
  final ValueChanged<Country> onCountryChanged;
  final TextEditingController branchController;
  final TextEditingController agentController;
  final VoidCallback onNext;
  final VoidCallback onSubmit;
  final bool isAgent;

  const SignupForm({
    super.key,
    required this.formKey,
    required this.phoneController,
    required this.nameController,
    required this.passwordController,
    required this.countryCode,
    required this.onCountryChanged,
    required this.onNext,
    required this.onSubmit,
    required this.branchController,
    required this.agentController,
    required this.isAgent,
  });

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  late Country country;
  @override
  void initState() {
    super.initState();
    country = countries.firstWhere((model) => model.code == 'IQ');
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              !widget.isAgent
                  ? 'إنشاء حساب مستخدم جديد'
                  : 'إنشاء حساب وكيل جديد'.tr(),
              style: AppTextStyles.semiBold20.copyWith(
                color: AppColors.textMain,
              ),
            ),
            const SizedBox(height: 4),

            Text(
              !widget.isAgent
                  ? 'إنشاء حساب جديد واستبدل نقاطك بهدايا ومنتجات مميزة بسهولة.'
                  : 'انضم كموزع وابدأ في استخدام نقاطك للحصول على المنتجات بسهولة.'
                        .tr(),
              style: AppTextStyles.regular16.copyWith(
                color: AppColors.textSubtle,
                height: 1.8,
              ),
            ),
            const SizedBox(height: 16),

            CustomTextFormField(
              controller: widget.nameController,
              obscureText: false,
              headerText: 'الاسم',

              hintText: 'ادخل اسمك'.tr(),
              prefixIcon: Container(
                padding: const EdgeInsets.all(10),
                height: 20,
                width: 20,
                child: SvgPicture.asset(
                  AppAssets.profileIcon,
                  color: AppColors.textMain,
                ),
              ),
              maxLines: 1,
              validator: (value) {
                if (value == null || value.isEmpty || value.trim().isEmpty) {
                  return 'يرجى ادخال اسمك'.tr();
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            PhoneNumberWithCountryPicker(
              backgroundColor: Colors.transparent,
              enableHeader: true,
              country: country,
              phoneController: widget.phoneController,
              changeCountry: widget.onCountryChanged,
            ),

            const SizedBox(height: 12),
            StatefulBuilder(
              builder: (context, setLocalState) {
                bool isObscure = false;
                return CustomTextFormField(
                  controller: widget.passwordController,
                  obscureText: !isObscure,
                  headerText: 'كلمة السر',
                  suffixIcon: GestureDetector(
                    onTap: () {
                      setLocalState(() {
                        isObscure = !isObscure;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      height: 20,
                      width: 20,
                      child: SvgPicture.asset(
                        isObscure
                            ? AppAssets.obsecureIcon
                            : AppAssets.unObsecureIcon,
                        height: 20,
                        width: 20,
                      ),
                    ),
                  ),
                  maxLines: 1,

                  hintText: 'ادخل كلمة السري'.tr(),
                  prefixIcon: Container(
                    padding: const EdgeInsets.all(10),
                    height: 20,
                    width: 20,
                    child: SvgPicture.asset(AppAssets.passwordIcon),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        value.trim().isEmpty) {
                      return 'يرجي ادخال كلمة السري'.tr();
                    }
                    return null;
                  },
                );
              },
            ),
            const SizedBox(height: 12),
            if (widget.isAgent)
              CustomDropdown(
                prefixIcon: Container(
                  padding: const EdgeInsets.all(10),
                  height: 20,
                  width: 20,
                  child: SvgPicture.asset(AppAssets.locationIcon),
                ),
                controller: widget.branchController,
                headerText: 'اختر الفرع المناسب'.tr(),
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى اختيار الفرع'.tr();
                  }
                  return null;
                },
                hintText: ' اختر الفرع'.tr(),
                items: [
                  PopupMenuItem<String>(
                    value: 'فرع 1',
                    child: Text('فرع 1'.tr()),
                  ),
                  PopupMenuItem<String>(
                    value: 'فرع 2',
                    child: Text('فرع 2'.tr()),
                  ),
                ],
              ),

            if (!widget.isAgent)
              CustomDropdown(
                prefixIcon: Container(
                  padding: const EdgeInsets.all(10),
                  height: 20,
                  width: 20,
                  child: SvgPicture.asset(AppAssets.agentTypeIcon),
                ),
                headerText: 'الوكيل',
                controller: widget.agentController,

                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى اختيار وكيل'.tr();
                  }
                  return null;
                },
                hintText: ' اختر وكيل'.tr(),
                items: [
                  PopupMenuItem<String>(
                    value: 'وكيل 1',
                    child: Text('وكيل 1'.tr()),
                  ),
                  PopupMenuItem<String>(
                    value: 'وكيل 2',
                    child: Text('وكيل 2'.tr()),
                  ),
                ],
              ),
            const SizedBox(height: 32),

            Column(
              children: [
                CustomButton(
                  isLoading: false,
                  widget: Text(
                    'متابعة التسجيل'.tr(),
                    style: AppTextStyles.semiBold16.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  onTap: widget.onSubmit,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${'هل لديك حساب؟'.tr()}  ',
                      style: AppTextStyles.regular12.copyWith(
                        color: AppColors.neutral500,
                      ),
                    ),
                    TextButton(
                      style: ButtonStyle(
                        padding: WidgetStateProperty.all(
                          const EdgeInsets.all(0),
                        ),
                      ),
                      onPressed: () => context.pop(),
                      child: Text(
                        'تسجيل الدخول'.tr(),
                        style: AppTextStyles.regular12.copyWith(
                          color: AppColors.primary1,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
