import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

class CategoriesCardItem extends StatelessWidget {
  const CategoriesCardItem({super.key});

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
          color: AppColors.primary50,
          border: Border.all(color: AppColors.primary200, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cabin_sharp, color: AppColors.primary800),

            SizedBox(height: 8),
            Text('ملابس '),
          ],
        ),
      ),
    );
  }
}
