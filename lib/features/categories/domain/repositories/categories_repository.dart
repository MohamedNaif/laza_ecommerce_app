import 'package:laza_ecommerce_app/core/api/result.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';

abstract class CategoriesRepository {
  Future<Result<PaginatedCategoriesModel>> getCategories({
    String? searchTerm,
    required int page,
    required int pageSize,
  });

  Future<Result<CategoryItemModel>> getCategoryById(String id);
  Future<Result<CategoryItemModel>> createCategory(Map<String, dynamic> body);
  Future<Result<CategoryItemModel>> updateCategory(
    String id,
    Map<String, dynamic> body,
  );
  Future<Result<void>> deleteCategory(String id);
}
