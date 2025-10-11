import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/helper/user_helper.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_button.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_cached_image.dart';
import 'package:go_router/go_router.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, this.product});
  final ProductItemModel? product;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 185,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.neutral100, width: 1),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 160,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CustomCachedImage(
                    imagePath:
                        product?.coverPictureUrl ??
                        'https://via.placeholder.com/150',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.neutral100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: SvgPicture.asset(
                        AppAssets.loveIcon,
                        width: 18,
                        height: 18,
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          AppColors.textMain,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),

                Positioned(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.yellow,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                        ),
                      ),
                      child: Text(
                        "الأكثر مبيعًا",
                        style: AppTextStyles.regular12.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        product?.price.toString() ?? '0',
                        style: AppTextStyles.bold20.copyWith(
                          color: AppColors.primary1,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    // const SizedBox(width: 4),
                    // Text(
                    //   "نقطة".tr(),
                    //   style: AppTextStyles.regular12.copyWith(
                    //     color: AppColors.textSubtle,
                    //   ),
                    //   overflow: TextOverflow.ellipsis,
                    //   maxLines: 1,
                    // ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Text(
                "متوفر".tr(),
                style: AppTextStyles.regular12.copyWith(
                  color: AppColors.statesSuccess,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              "تلفزيون ذكي فائق الوضوح - 55 بوصة (يمكن تعديل الحجم)".tr(),
              style: AppTextStyles.medium16.copyWith(color: AppColors.textMain),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const SizedBox(height: 4),
          CustomButton(
            onTap: () {
              context.push(Routes.productDetailsPage);
            },
            widget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (UserHelper.isAgent())
                  SvgPicture.asset(
                    AppAssets.cartIcon,
                    height: 20,
                    width: 20,
                    colorFilter: ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                const SizedBox(width: 8),
                Text(
                  UserHelper.isAgent()
                      ? 'إضافة إلى السلة'.tr()
                      : 'عرض التفاصيل'.tr(),
                  style: AppTextStyles.regular14.copyWith(color: Colors.white),
                ),
              ],
            ),
            textStyle: AppTextStyles.regular14.copyWith(color: AppColors.white),
            color: AppColors.primary1,
            borderRadius: 12,
          ),
        ],
      ),
    );
  }
}
