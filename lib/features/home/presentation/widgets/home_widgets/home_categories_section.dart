import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/section_header.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_categoies_list.dart';
import 'package:go_router/go_router.dart';

class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.primary100),
        child: Column(
          children: [
            SectionHeader(
              title: "الأقسام".tr(),
              onViewAllPressed: () {
                context.push(Routes.categories, extra: 'الأقسام'.tr());
              },
            ),
            Expanded(child: HomeCategoriesList()),
          ],
        ),
      ),
    );
  }
}
