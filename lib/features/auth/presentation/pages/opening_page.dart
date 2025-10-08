import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/constants/app_strings.dart';
import 'package:laza_ecommerce_app/core/storage/cache_helper.dart';
import 'package:go_router/go_router.dart';

class OpeningPage extends StatelessWidget {
  const OpeningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  AppAssets.logoImage,
                  fit: BoxFit.cover,
                  height: 200,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'أهلاً وسهلاً في عالمنا! 🌟'.tr(),
                style: AppTextStyles.semiBold20.copyWith(
                  color: AppColors.textMain,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'هل أنت المبدع الحرفي أم الشريك الاستراتيجي الوكيل؟ اختر طريقك لنبدأ الرحلة!'
                    .tr(),
                style: AppTextStyles.regular16.copyWith(
                  color: AppColors.textSubtle,
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: AppColors.lightBorder,
                          width: 1,
                        ),
                      ),
                    ),
                    onPressed: () {
                      AppSharedPreferences.setInt(
                        value: 0,
                        key: AppStrings.appRole,
                      );
                      context.push(Routes.login);
                    },
                    child: Row(
                      children: [
                        Text(
                          'وكيل'.tr(),
                          style: AppTextStyles.regular20.copyWith(
                            color: AppColors.textMain,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SvgPicture.asset(
                          AppAssets.agentIcon,
                          height: 50,
                          width: 50,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: AppColors.lightBorder,
                          width: 1,
                        ),
                      ),
                    ),
                    onPressed: () {
                      AppSharedPreferences.setInt(
                        value: 1,
                        key: AppStrings.appRole,
                      );
                      context.push(Routes.login);
                    },
                    child: Row(
                      children: [
                        Text(
                          ' فني'.tr(),
                          style: AppTextStyles.regular20.copyWith(
                            color: AppColors.textMain,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SvgPicture.asset(
                          AppAssets.technicalIcon,
                          height: 50,
                          width: 50,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
