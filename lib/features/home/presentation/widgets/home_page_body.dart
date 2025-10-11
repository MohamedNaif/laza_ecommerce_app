import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce_app/core/widgets/banner_slider.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';
import 'package:laza_ecommerce_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_categories_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_filter_search_section.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_widgets/home_product_most_sale_section.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';

class HomePageBody extends StatefulWidget {
  const HomePageBody({super.key});

  @override
  State<HomePageBody> createState() => _HomePageBodyState();
}

class _HomePageBodyState extends State<HomePageBody> {
  PaginatedCategoriesModel? categories;
  PaginatedProductsModel? products;

  @override
  void initState() {
    super.initState();
    // trigger initial load
    context.read<HomeCubit>().loadHomeData();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state is HomeLoaded) {
          setState(() {
            categories = state.categories;
            products = state.products;
          });
        }
      },
      builder: (context, state) {
        // loading state - show a centered progress indicator
        if (state is HomeLoading) {
          return CustomScrollView(
            slivers: const [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
          );
        }

        // failure state - show message with retry button
        if (state is HomeFailure) {
          return CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.message,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () =>
                              context.read<HomeCubit>().loadHomeData(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        // loaded or initial state - show normal home content
        return CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SearchAndFilterSection(
                  onTapFilter: () {},
                  onChange: (value) {
                    // Handle search input change if needed; you can call cubit methods here
                  },
                  onSubmitted: (value) {
                    // Handle search submission if needed
                  },
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: BannerSlider(
                images: const [
                  "https://media.istockphoto.com/id/639275740/photo/elegant-gentleman.jpg?s=2048x2048&w=is&k=20&c=LcMBQ_dudvb-jGhidzFo5ZV31nigYxlRptNnUwIrkGk=",
                  "https://media.istockphoto.com/id/901960792/photo/man-straightens-his-jacket-isolated-on-light-background.jpg?s=2048x2048&w=is&k=20&c=tJL-TX_sl7Bjrczxv57gHUigKp5rZQjEAIU6EpoI9Uw=",
                  "https://media.istockphoto.com/id/648369926/photo/gentleman-in-suit.jpg?s=2048x2048&w=is&k=20&c=3e24pXUA6xcQG0rBz0ibtVIVbq250Rgwc7rBsdOoQGA=",
                ],
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: HomeCategoriesSection(categorys: categories),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
             SliverToBoxAdapter(child: ProductSection(
              products: products,
            )),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        );
      },
    );
  }
}
