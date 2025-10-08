import 'package:laza_ecommerce_app/core/api/api_consumer.dart';
import 'package:laza_ecommerce_app/core/api/end_points.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';

abstract class CategoriesRemoteDataSource {
  Future<PaginatedCategoriesModel> getCategories({
    String? searchTerm,
    required int page,
    required int pageSize,
  });

  Future<CategoryItemModel> getCategoryById(String id);

  Future<CategoryItemModel> createCategory(Map<String, dynamic> body);

  Future<CategoryItemModel> updateCategory(
    String id,
    Map<String, dynamic> body,
  );

  Future<void> deleteCategory(String id);
}

class CategoriesRemoteDataSourceImpl implements CategoriesRemoteDataSource {
  final ApiConsumer api;
  CategoriesRemoteDataSourceImpl(this.api);

  @override
  Future<PaginatedCategoriesModel> getCategories({
    String? searchTerm,
    required int page,
    required int pageSize,
  }) async {
    final res = await api.get(path: EndPoints.categories);
    // Some endpoints return a list wrapped; adapt in model factory
    return PaginatedCategoriesModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<CategoryItemModel> getCategoryById(String id) async {
    final res = await api.get(path: '${EndPoints.categories}/$id');
    if (res == null || (res is String && res.isEmpty)) {
      throw Exception('Category not found');
    }
    return CategoryItemModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<CategoryItemModel> createCategory(Map<String, dynamic> body) async {
    final res = await api.post(path: EndPoints.categories, body: body);
    return CategoryItemModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<CategoryItemModel> updateCategory(
    String id,
    Map<String, dynamic> body,
  ) async {
    final res = await api.put(path: '${EndPoints.categories}/$id', body: body);
    return CategoryItemModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<void> deleteCategory(String id) async {
    await api.delete(path: '${EndPoints.categories}/$id');
  }
}
