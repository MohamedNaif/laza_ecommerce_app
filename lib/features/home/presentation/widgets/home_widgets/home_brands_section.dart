import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/section_header.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_brands_list.dart';
import 'package:go_router/go_router.dart';

class HomeBrandsSection extends StatelessWidget {
  const HomeBrandsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          SectionHeader(
            title: "براندات".tr(),
            onViewAllPressed: () {
              context.push(
                Routes.brands,
                extra: {'title': "براندات".tr(), 'isFromBrand': true},
              );
            },
          ),
          SizedBox(height: 8),
          HomeBrandsList(),
        ],
      ),
    );
  }
}
