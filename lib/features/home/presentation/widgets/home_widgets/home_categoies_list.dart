import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';
import 'package:laza_ecommerce_app/features/categories/presentation/widgets/categoires_card.dart';

class HomeCategoriesList extends StatelessWidget {
  const HomeCategoriesList({super.key, this.categorys});
  final PaginatedCategoriesModel? categorys;

  @override
  Widget build(BuildContext context) {
    // Get the actual item count, defaulting to 0 if null
    final itemCount = categorys?.items.length ?? 0;

    // Show empty state if no categories
    if (itemCount == 0) {
      return Center(
        child: Text('No categories available'),
      );
    }

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder: (_, index) {
        // Add null safety check
        final item = categorys?.items[index];
        
        return CategoriesCard(
          category: item,
        );
      },
      itemCount: itemCount,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(width: 8),
    );
  }
}