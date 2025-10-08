import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/section_header.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_ reward_list.dart';
import 'package:go_router/go_router.dart';

class HomeRewardSection extends StatelessWidget {
  const HomeRewardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Ink(
      padding: const EdgeInsets.symmetric(vertical: 16),
      color: AppColors.primary50,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: SectionHeader(
              title: "مكافآتك في انتظارك!".tr(),
              onViewAllPressed: () {
                context.push(Routes.rewards);
              },
            ),
          ),

          const SizedBox(height: 8),

          HomeRewardList(),
        ],
      ),
    );
  }
}
