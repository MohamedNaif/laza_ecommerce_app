import 'package:laza_ecommerce_app/core/api/api_consumer.dart';
import 'package:laza_ecommerce_app/core/api/end_points.dart';
import 'package:laza_ecommerce_app/features/products/data/models/product_models.dart';

abstract class ProductsRemoteDataSource {
  Future<PaginatedProductsModel> getProducts({
    // String? searchTerm,
    // String? category,
    // int? minPrice,
    // int? maxPrice,
    // bool? isInStock,
    // String? sortBy,
    // String? sortOrder,
    required int page,
    required int pageSize,
  });

  Future<ProductItemModel> getProductById(String id);

  Future<ProductItemModel> createProduct(Map<String, dynamic> body);

  Future<ProductItemModel> updateProduct(String id, Map<String, dynamic> body);

  Future<void> deleteProduct(String id);
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final ApiConsumer api;
  ProductsRemoteDataSourceImpl(this.api);

  @override
  Future<PaginatedProductsModel> getProducts({
    // String? searchTerm,
    // String? category,
    // int? minPrice,
    // int? maxPrice,
    // bool? isInStock,
    // String? sortBy,
    // String? sortOrder,
    required int page,
    required int pageSize,
  }) async {
    final res = await api.get(
      path: EndPoints.products,
      queryParameters: {
      //   'searchTerm': searchTerm,
      //   'category': category,
      //   'minPrice': minPrice,
      //   'maxPrice': maxPrice,
      //   'isInStock': isInStock,
      //   'sortBy': sortBy,
      //   'sortOrder': sortOrder,
        'page': page,
        'pageSize': pageSize,
      },
    );
    return PaginatedProductsModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<ProductItemModel> getProductById(String id) async {
    final res = await api.get(path: '${EndPoints.products}/$id');
    // API returns 204 for missing; upstream should handle nulls, here we'll throw if empty
    if (res == null || (res is String && res.isEmpty)) {
      throw Exception('Product not found');
    }
    return ProductItemModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<ProductItemModel> createProduct(Map<String, dynamic> body) async {
    final res = await api.post(path: EndPoints.products, body: body);
    return ProductItemModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<ProductItemModel> updateProduct(
    String id,
    Map<String, dynamic> body,
  ) async {
    final res = await api.put(path: '${EndPoints.products}/$id', body: body);
    return ProductItemModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<void> deleteProduct(String id) async {
    await api.delete(path: '${EndPoints.products}/$id');
  }
}
