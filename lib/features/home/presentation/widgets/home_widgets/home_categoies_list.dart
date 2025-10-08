import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/features/categories/presentation/widgets/categoires_card.dart';

class HomeCategoriesList extends StatelessWidget {
  const HomeCategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder: (_, index) {
        return CategoriesCard();
      },
      itemCount: 10,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(width: 8),
    );
  }
}
