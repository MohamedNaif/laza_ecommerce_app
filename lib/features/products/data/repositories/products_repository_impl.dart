import 'package:dio/dio.dart';
import 'package:laza_ecommerce_app/core/api/result.dart';
import 'package:laza_ecommerce_app/core/errors/failures.dart';
import 'package:laza_ecommerce_app/features/products/data/datasource/products_remote_data_source.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';
import 'package:laza_ecommerce_app/features/products/domain/repositories/products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remote;
  ProductsRepositoryImpl(this.remote);

  Failures _mapError(Object e) {
    if (e is DioException) {
      return ServerFailure.fromDioException(dioException: e);
    }
    return ServerFailure(errMessage: e.toString());
  }

  @override
  Future<Result<PaginatedProductsModel>> getProducts({
    String? searchTerm,
    String? category,
    int? minPrice,
    int? maxPrice,
    bool? isInStock,
    String? sortBy,
    String? sortOrder,
    required int page,
    required int pageSize,
  }) async {
    try {
      final data = await remote.getProducts(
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
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<ProductItemModel>> getProductById(String id) async {
    try {
      final data = await remote.getProductById(id);
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<ProductItemModel>> createProduct(
    Map<String, dynamic> body,
  ) async {
    try {
      final data = await remote.createProduct(body);
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<ProductItemModel>> updateProduct(
    String id,
    Map<String, dynamic> body,
  ) async {
    try {
      final data = await remote.updateProduct(id, body);
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> deleteProduct(String id) async {
    try {
      await remote.deleteProduct(id);
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }
}
