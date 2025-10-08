import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';

class CategoriesCard extends StatelessWidget {
  const CategoriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 65,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        horizontalTitleGap: 10,
        minVerticalPadding: 0,
        dense: true,
        visualDensity: VisualDensity.compact,

        titleAlignment: ListTileTitleAlignment.center,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        tileColor: AppColors.white,
        title: Text(
          "قسم ",
          style: AppTextStyles.regular12.copyWith(color: AppColors.textMain),
        ),
        leading: Icon(Icons.home),
      ),
    );
  }
}
