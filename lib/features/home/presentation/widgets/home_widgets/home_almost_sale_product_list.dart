import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/features/products/presentation/widgets/product_card.dart';

class HomeProductsMostSaleList extends StatelessWidget {
  const HomeProductsMostSaleList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(0),
      scrollDirection: Axis.horizontal,
      itemBuilder: (_, index) {
        return ProductCard();
      },
      itemCount: 5,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(width: 8),
    );
  }
}
