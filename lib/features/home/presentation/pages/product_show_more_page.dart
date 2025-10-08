import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/custom_details_appbar.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/filter_tapbar.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_filter_search_section.dart';
import 'package:laza_ecommerce_app/features/products/presentation/widgets/product_card.dart';

class ProductShowMorePage extends StatelessWidget {
  const ProductShowMorePage({
    super.key,
    required this.title,
    this.isFromBrand = false,
  });
  final String title;
  final bool isFromBrand;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomDetailsAppbar(isFromBrand: isFromBrand, title: title),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SearchAndFilterSection(
                onTapFilter: () {
                  log('==========Filter tapped');
                },
                onChange: (value) {
                  log('=======Search input changed: $value');
                },
                onSubmitted: (value) {
                  log('========Search submitted: $value');
                },
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16,
              ),
              decoration: BoxDecoration(color: AppColors.primary50),
              child: FilterTabBar(
                labels: [
                  'الكل',
                  'التلفزيون/الصوت',
                  'التلفزيون',
                  'موبايلات',
                  'أجهزة منزلية',
                  'ألعاب',
                  'أجهزة كمبيوتر',
                ],
                onTap: (index) {
                  log('=====tab bar Index $index');
                },
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 300,
                  mainAxisExtent: 290,
                  childAspectRatio: 1,

                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: 20,
                itemBuilder: (context, index) {
                  return ProductCard();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
