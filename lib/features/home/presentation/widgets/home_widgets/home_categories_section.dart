import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/section_header.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_categoies_list.dart';
import 'package:go_router/go_router.dart';

class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({super.key, this.categorys});
  final PaginatedCategoriesModel ? categorys;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primary1.withValues(alpha: 0.1),
        ),
        child: Column(
          children: [
            SectionHeader(
              title: "الأقسام",
              onViewAllPressed: () {
                context.push(Routes.categories, extra: 'الأقسام');
              },
            ),
            Expanded(child: HomeCategoriesList(
              categorys:categorys,
            )),
          ],
        ),
      ),
    );
  }
}
