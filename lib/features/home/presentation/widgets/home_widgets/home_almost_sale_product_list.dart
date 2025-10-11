import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';
import 'package:laza_ecommerce_app/features/products/presentation/widgets/product_card.dart';

class HomeProductsList extends StatelessWidget {
  const HomeProductsList({super.key, this.products});
  final PaginatedProductsModel? products;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(0),
      scrollDirection: Axis.horizontal,
      itemBuilder: (_, index) {
        return ProductCard(
          product: products?.items[index],
        );
      },
      itemCount: products?.items.length ?? 0,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(width: 8),
    );
  }
}
