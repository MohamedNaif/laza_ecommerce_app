import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/constants/app_strings.dart';
import 'package:laza_ecommerce_app/core/storage/cache_helper.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_phone_form_field_with_country_picker.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_text_form_field.dart';
// Removed legacy LoginCubit usage
import 'package:laza_ecommerce_app/features/auth/presentation/widgets/login_widgets/login_btns.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/countries.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _countryCode = '+964';
  late Country country;
  late bool isAgent;
  @override
  void initState() {
    super.initState();
    country = countries.firstWhere((model) => model.code == 'IQ');
    isAgent = AppSharedPreferences.getInt(key: AppStrings.appRole) == 0;
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: AlignmentDirectional.centerStart,

                child: IconButton(
                  onPressed: () => context.push(Routes.openingPage),
                  icon: SvgPicture.asset(
                    AppAssets.rightArrowIcon,
                    height: 20,
                    width: 20,
                    color: AppColors.textMain,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 0),
            Image.asset(AppAssets.logoImage, width: 220),
            const SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'مرحبًا بك مرة أخرى 👋'.tr(),
                      style: AppTextStyles.bold20.copyWith(
                        color: AppColors.textMain,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      isAgent
                          ? 'سجّل دخولك إلى حسابك وابدأ باستخدام نقاطك لشراء المنتجات.'
                                .tr()
                          : ' استبدل نقاطك بهداياك المفضلة.'.tr(),
                      style: AppTextStyles.regular16.copyWith(
                        color: AppColors.textSubtle,
                        height: 1.8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'رقم الهاتف'.tr(),
                    style: AppTextStyles.regular14.copyWith(
                      color: AppColors.textMain,
                    ),
                  ),
                  SizedBox(height: 8),
                  PhoneNumberWithCountryPicker(
                    backgroundColor: AppColors.neutral100,
                    enableHeader: false,
                    country: country,
                    phoneController: _phoneController,
                    changeCountry: (country) {
                      if ("+${country.code}" != _countryCode) {
                        _phoneController.clear();
                      }
                      setState(
                        () => _countryCode = '+${country.fullCountryCode}',
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                StatefulBuilder(
                  builder: (context, setLocalState) {
                    bool isObscure = false;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: CustomTextFormField(
                        headerText: "كلمة السر".tr(),
                        controller: _passwordController,
                        obscureText: !isObscure,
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

                        hintText: 'ادخل الرقم السري'.tr(),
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
                            return 'يرجي ادخل الرقم السري'.tr();
                          }
                          return null;
                        },
                      ),
                    );
                  },
                ),
                const SizedBox(height: 2),
                TextButton(
                  onPressed: () => context.push(Routes.forgetPassword),
                  child: Text(
                    'هل نسيت كلمة السر؟'.tr(),
                    style: AppTextStyles.regular14.copyWith(
                      color: AppColors.primary1,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: LoginBtns(
                formKey: _formKey,
                loginCubit: null,
                authCubit: authCubit,
                countryCodeCallBack: (countryCode) => _countryCode,
                phoneController: _phoneController,
                passwordController: _passwordController,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
