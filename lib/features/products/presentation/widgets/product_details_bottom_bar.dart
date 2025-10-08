import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_button.dart';

class ProductDetailsBottomBar extends StatefulWidget {
  const ProductDetailsBottomBar({Key? key}) : super(key: key);

  @override
  State<ProductDetailsBottomBar> createState() =>
      _ProductDetailsBottomBarState();
}

class _ProductDetailsBottomBarState extends State<ProductDetailsBottomBar> {
  int quantity = 1;

  void _increment() {
    setState(() {
      quantity++;
      log("Quantity incremented: $quantity");
    });
  }

  void _decrement() {
    setState(() {
      if (quantity > 1) quantity--;
      log("Quantity decremented: $quantity");
    });
  }

  void _addToCart() {
    setState(() {
      quantity++;
    });
    log("Added to cart: $quantity items");
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ).copyWith(bottom: 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.neutral200),
              ),
              child: Row(
                children: [
                  IconButton(
                    style: IconButton.styleFrom(
                      shape: RoundedRectangleBorder().copyWith(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      AppAssets.addIcon,
                      colorFilter: ColorFilter.mode(
                        AppColors.textMain,
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: _increment,
                  ),
                  Text('$quantity', style: AppTextStyles.regular20),
                  IconButton(
                    style: IconButton.styleFrom(
                      shape: RoundedRectangleBorder().copyWith(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      AppAssets.minseIcon,
                      colorFilter: ColorFilter.mode(
                        AppColors.textMain,
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: quantity <= 1 ? null : _decrement,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: CustomButton(
                widget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppAssets.cartIcon,
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'إضافة إلى السلة'.tr(),
                      style: AppTextStyles.regular16.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                height: 47,
                onTap: _addToCart,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
