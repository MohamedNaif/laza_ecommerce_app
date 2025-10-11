import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/section_header.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_almost_sale_product_list.dart';
import 'package:go_router/go_router.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';

class ProductSection extends StatelessWidget {
  const ProductSection({super.key, this.products});
 final PaginatedProductsModel? products;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          SectionHeader(
            title: "المنتجات",
            onViewAllPressed: () {
              context.push(
                Routes.productShowMore,
                extra: {'title': "المنتجات"},
              );
            },
          ),
          SizedBox(height: 8),
          SizedBox(height: 300, child: HomeProductsList(
            products: products,
          )),
        ],
      ),
    );
  }
}
