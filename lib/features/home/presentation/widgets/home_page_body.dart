import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/helper/user_helper.dart';
import 'package:laza_ecommerce_app/core/widgets/banner_slider.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/custom_replace_point_card.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_brands_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_categories_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_filter_search_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_point_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_product_most_sale_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_reward_section.dart';
import 'package:go_router/go_router.dart';

class HomePageBody extends StatelessWidget {
  const HomePageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: UserHelper.isAgent()
                ? HomePointSection(totalPoints: 8000, availablePoints: 3000)
                : CustomReplacePointCard(
                    totalPoints: 2510,
                    title: "إجمالي النقاط".tr(),
                    subtitle: "نقاط متاحة".tr(),
                    buttonText: "استبدل الآن".tr(),
                    onButtonTap: () {
                      context.push(Routes.rewards);
                    },

                    tagIcon: AppAssets.tagPointCard,
                    topRightIcon: AppAssets.pointCardTopIcon,
                    bottomLeftIcon: AppAssets.pointCardTopIcon,
                  ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SearchAndFilterSection(
              onTapFilter: () {},
              onChange: (value) {
                // Handle search input change
              },
              onSubmitted: (value) {
                // Handle search submission
              },
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: BannerSlider(
            images: [
              "https://media.istockphoto.com/id/1397790017/photo/a-close-up-view-of-an-unrecognizable-females-hand-holding-some-beauty-product.webp?a=1&b=1&s=612x612&w=0&k=20&c=dqOqCT_rcJypQ1TbSTco5rV0WC_7b1p-A2ijg9Qa3Uc=",
              "https://media.istockphoto.com/id/2177135894/photo/the-inside-of-a-working-warehouse-dispatch-centre.webp?a=1&b=1&s=612x612&w=0&k=20&c=3xVP2qD7AH8faztTkSR1bGGaiwT8kVA9fjhXCFct0Z4=",
              "https://images.unsplash.com/photo-1616423641454-caa695af6a0f?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fHByb2R1Y3QlMjBpbWFnZXxlbnwwfHwwfHx8MA%3D%3D",
            ],
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: HomeCategoriesSection()),
        SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: ProductAlmostSalesSection()),
        SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: HomeBrandsSection()),
        SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: HomeRewardSection()),
      ],
    );
  }
}
