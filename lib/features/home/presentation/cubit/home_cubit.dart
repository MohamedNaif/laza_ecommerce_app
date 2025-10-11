import 'package:bloc/bloc.dart';
import 'package:laza_ecommerce_app/features/categories/domain/repositories/categories_repository.dart';
import 'package:laza_ecommerce_app/features/products/domain/repositories/products_repository.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final CategoriesRepository categoriesRepo;
  final ProductsRepository productsRepo;

  HomeCubit({required this.categoriesRepo, required this.productsRepo})
    : super(HomeInitial());

  /// Load both categories and products (used by home page)
  Future<void> loadHomeData({
    int categoriesPage = 1,
    int categoriesPageSize = 10,
    int productsPage = 1,
    int productsPageSize = 10,
  }) async {
    emit(HomeLoading());

    final catRes = await categoriesRepo.getCategories(
      page: categoriesPage,
      pageSize: categoriesPageSize,
    );

    final prodRes = await productsRepo.getProducts(
      page: productsPage,
      pageSize: productsPageSize,
    );

    String? error;
    PaginatedCategoriesModel? categoriesPageModel;
    PaginatedProductsModel? productsPageModel;

    catRes.fold(
      (failure) => error = failure.errMessage,
      (data) => categoriesPageModel = data,
    );

    prodRes.fold(
      (failure) => error ??= failure.errMessage,
      (data) => productsPageModel = data,
    );

    if (error != null) {
      emit(HomeFailure(error!));
      return;
    }

    // both succeeded
    emit(
      HomeLoaded(
        categories: categoriesPageModel!,
        products: productsPageModel!,
      ),
    );
  }

  /// Optional: helper to refresh only categories
  Future<void> loadCategories({int page = 1, int pageSize = 10}) async {
    emit(HomeLoading());

    final catRes = await categoriesRepo.getCategories(
      page: page,
      pageSize: pageSize,
    );

    String? error;
    PaginatedCategoriesModel? categoriesModel;
    catRes.fold(
      (failure) => error = failure.errMessage,
      (data) => categoriesModel = data,
    );

    if (error != null) {
      emit(HomeFailure(error!));
      return;
    }

    // ensure we have products to include in HomeLoaded:
    PaginatedProductsModel? productsModel;
    if (state is HomeLoaded) {
      productsModel = (state as HomeLoaded).products;
    } else {
      final prodRes = await productsRepo.getProducts(page: 1, pageSize: 10);
      prodRes.fold(
        (failure) => error = failure.errMessage,
        (data) => productsModel = data,
      );

      if (error != null) {
        emit(HomeFailure(error!));
        return;
      }
    }

    emit(HomeLoaded(categories: categoriesModel!, products: productsModel!));
  }

  /// Optional: helper to refresh only products
  Future<void> loadProducts({int page = 1, int pageSize = 10}) async {
    emit(HomeLoading());

    final prodRes = await productsRepo.getProducts(
      page: page,
      pageSize: pageSize,
    );

    String? error;
    PaginatedProductsModel? productsModel;
    prodRes.fold(
      (failure) => error = failure.errMessage,
      (data) => productsModel = data,
    );

    if (error != null) {
      emit(HomeFailure(error!));
      return;
    }

    // ensure we have categories to include in HomeLoaded:
    PaginatedCategoriesModel? categoriesModel;
    if (state is HomeLoaded) {
      categoriesModel = (state as HomeLoaded).categories;
    } else {
      final catRes = await categoriesRepo.getCategories(page: 1, pageSize: 10);
      catRes.fold(
        (failure) => error = failure.errMessage,
        (data) => categoriesModel = data,
      );

      if (error != null) {
        emit(HomeFailure(error!));
        return;
      }
    }

    emit(HomeLoaded(categories: categoriesModel!, products: productsModel!));
  }
}
