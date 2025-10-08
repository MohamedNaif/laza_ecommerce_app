import 'package:flutter/material.dart';

import 'package:laza_ecommerce_app/features/products/presentation/widgets/products_page_body.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: ProductsPageBody()));
  }
}
