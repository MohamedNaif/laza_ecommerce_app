import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';
import 'package:laza_ecommerce_app/features/categories/presentation/widgets/categories_item.dart';
import 'package:laza_ecommerce_app/features/home/presentation/cubit/home_cubit.dart';

import '../../../../core/widgets/commen_widgets/custom_details_appbar.dart';

class CategoriesPageBody extends StatefulWidget {
  const CategoriesPageBody({super.key});

  @override
  State<CategoriesPageBody> createState() => _CategoriesPageBodyState();
}

class _CategoriesPageBodyState extends State<CategoriesPageBody> {
  PaginatedCategoriesModel? categories;
  @override
  initState() {
    super.initState();
    // trigger initial load
    context.read<HomeCubit>().loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomDetailsAppbar(isFromBrand: false, title: 'الأقسام'.tr()),
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
         
          if (state is HomeLoaded) {
            categories = state.categories;
          }
         
        },
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is HomeFailure) {
            return Center(child: Text(state.message));
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16.0),
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 120,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: categories?.items.length ?? 0,
            itemBuilder: (context, index) {
              // Replace with your category widget
              return CategoriesCardItem(
                category: categories?.items[index],
              );
            },
          );
        },
      ),
    );
  }
}
