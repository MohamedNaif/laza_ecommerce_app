import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/features/brands/presentation/widgets/brand_card.dart';

class HomeBrandsList extends StatelessWidget {
  const HomeBrandsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return BrandCard();
        },
        itemCount: 10,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: 8),
      ),
    );
  }
}
