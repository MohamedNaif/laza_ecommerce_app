import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/features/categories/presentation/widgets/categories_page_body.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: CategoriesPageBody()));
  }
}
