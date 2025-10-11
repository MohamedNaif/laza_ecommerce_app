import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';

class CategoriesCardItem extends StatelessWidget {
  const CategoriesCardItem({super.key, this.category});

  final CategoryItemModel? category;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push(
          Routes.productShowMore,
          extra: {'title': 'Category', 'isFromBrand': false},
        );
      },
      child: Container(
        height: 81,
        width: 110,
        decoration: BoxDecoration(
          color: AppColors.primary1.withValues(alpha: 0.1),
          border: Border.all(color: AppColors.grayscaleBorder, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.network(
              category?.coverPictureUrl ?? '',
              height: 40,
              width: 40,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.image_not_supported_outlined,
                  size: 40,
                  color: AppColors.primary600,
                );
              },
            ),

            SizedBox(height: 8),
            Text(category?.name ?? '', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
