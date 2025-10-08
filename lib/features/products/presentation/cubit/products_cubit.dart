import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';
import 'package:laza_ecommerce_app/features/products/domain/repositories/products_repository.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepository repo;
  ProductsCubit(this.repo) : super(ProductsInitial());

  Future<void> loadProducts({
    String? searchTerm,
    String? category,
    int? minPrice,
    int? maxPrice,
    bool? isInStock,
    String? sortBy,
    String? sortOrder,
    int page = 1,
    int pageSize = 20,
  }) async {
    emit(ProductsLoading());
    final res = await repo.getProducts(
      searchTerm: searchTerm,
      category: category,
      minPrice: minPrice,
      maxPrice: maxPrice,
      isInStock: isInStock,
      sortBy: sortBy,
      sortOrder: sortOrder,
      page: page,
      pageSize: pageSize,
    );
    res.fold(
      (failure) => emit(ProductsFailure(failure.errMessage)),
      (data) => emit(ProductsLoaded(data.items, data.page, data.totalCount)),
    );
  }
}
