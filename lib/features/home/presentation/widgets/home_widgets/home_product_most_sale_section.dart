import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/section_header.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_almost_sale_product_list.dart';
import 'package:go_router/go_router.dart';

class ProductAlmostSalesSection extends StatelessWidget {
  const ProductAlmostSalesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          SectionHeader(
            title: "المنتجات الأكثر مبيعا".tr(),
            onViewAllPressed: () {
              context.push(
                Routes.productShowMore,
                extra: {'title': "المنتجات الأكثر مبيعا".tr()},
              );
            },
          ),
          SizedBox(height: 8),
          SizedBox(height: 300, child: HomeProductsMostSaleList()),
        ],
      ),
    );
  }
}
