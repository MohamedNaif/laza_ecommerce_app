import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/features/categories/presentation/widgets/categories_item.dart';

import '../../../../core/widgets/commen_widgets/custom_details_appbar.dart';

class CategoriesPageBody extends StatelessWidget {
  const CategoriesPageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomDetailsAppbar(isFromBrand: false, title: 'الأقسام'.tr()),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 120,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: 9,
        itemBuilder: (context, index) {
          // Replace with your category widget
          return CategoriesCardItem();
        },
      ),
    );
  }
}
