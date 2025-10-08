import 'package:dio/dio.dart';
import 'package:laza_ecommerce_app/core/api/result.dart';
import 'package:laza_ecommerce_app/core/errors/failures.dart';
import 'package:laza_ecommerce_app/features/categories/data/datasource/categories_remote_data_source.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';
import 'package:laza_ecommerce_app/features/categories/domain/repositories/categories_repository.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  final CategoriesRemoteDataSource remote;
  CategoriesRepositoryImpl(this.remote);

  Failures _mapError(Object e) {
    if (e is DioException) {
      return ServerFailure.fromDioException(dioException: e);
    }
    return ServerFailure(errMessage: e.toString());
  }

  @override
  Future<Result<PaginatedCategoriesModel>> getCategories({
    String? searchTerm,
    required int page,
    required int pageSize,
  }) async {
    try {
      final data = await remote.getCategories(
        searchTerm: searchTerm,
        page: page,
        pageSize: pageSize,
      );
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<CategoryItemModel>> getCategoryById(String id) async {
    try {
      final data = await remote.getCategoryById(id);
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<CategoryItemModel>> createCategory(
    Map<String, dynamic> body,
  ) async {
    try {
      final data = await remote.createCategory(body);
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<CategoryItemModel>> updateCategory(
    String id,
    Map<String, dynamic> body,
  ) async {
    try {
      final data = await remote.updateCategory(id, body);
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> deleteCategory(String id) async {
    try {
      await remote.deleteCategory(id);
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }
}
