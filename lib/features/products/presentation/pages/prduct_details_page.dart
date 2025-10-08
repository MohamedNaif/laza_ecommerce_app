import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/custom_details_appbar.dart';
import 'package:laza_ecommerce_app/features/products/presentation/widgets/product_details_widgets/product_details_body.dart';
import 'package:laza_ecommerce_app/features/products/presentation/widgets/product_details_bottom_bar.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomDetailsAppbar(
        isFromBrand: false,
        title: 'تفاصيل المنتج'.tr(),

        actions: [
          IconButton(
            padding: EdgeInsets.all(0),
            onPressed: () {},
            icon: SvgPicture.asset(AppAssets.loveIcon),
          ),
          IconButton(
            padding: EdgeInsets.all(0),
            onPressed: () {},
            icon: SvgPicture.asset(AppAssets.shareIcon),
          ),
        ],
      ),
      body: SafeArea(child: ProductDetailsBody()),
      bottomNavigationBar: const ProductDetailsBottomBar(),
    );
  }
}
