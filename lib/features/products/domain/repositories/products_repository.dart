import 'package:laza_ecommerce_app/core/api/result.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';

abstract class ProductsRepository {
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
  });

  Future<Result<ProductItemModel>> getProductById(String id);
  Future<Result<ProductItemModel>> createProduct(Map<String, dynamic> body);
  Future<Result<ProductItemModel>> updateProduct(
    String id,
    Map<String, dynamic> body,
  );
  Future<Result<void>> deleteProduct(String id);
}
