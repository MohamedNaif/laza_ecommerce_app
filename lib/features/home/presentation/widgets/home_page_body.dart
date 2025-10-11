import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/core/widgets/banner_slider.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_brands_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_categories_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_filter_search_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_product_most_sale_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_reward_section.dart';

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
              "https://media.istockphoto.com/id/639275740/photo/elegant-gentleman.jpg?s=2048x2048&w=is&k=20&c=LcMBQ_dudvb-jGhidzFo5ZV31nigYxlRptNnUwIrkGk=",
              "https://media.istockphoto.com/id/901960792/photo/man-straightens-his-jacket-isolated-on-light-background.jpg?s=2048x2048&w=is&k=20&c=tJL-TX_sl7Bjrczxv57gHUigKp5rZQjEAIU6EpoI9Uw=",
              "https://media.istockphoto.com/id/648369926/photo/gentleman-in-suit.jpg?s=2048x2048&w=is&k=20&c=3e24pXUA6xcQG0rBz0ibtVIVbq250Rgwc7rBsdOoQGA=",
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
