class ProductItemModel {
  final String id;
  final String productCode;
  final String name;
  final String description;
  final String arabicName;
  final String arabicDescription;
  final String coverPictureUrl;
  final List<String> productPictures;
  final double price;
  final int stock;
  final double weight;
  final String color;
  final double rating;
  final int reviewsCount;
  final int discountPercentage;
  final String sellerId;
  final List<String> categories;

  ProductItemModel({
    required this.id,
    required this.productCode,
    required this.name,
    required this.description,
    required this.arabicName,
    required this.arabicDescription,
    required this.coverPictureUrl,
    required this.productPictures,
    required this.price,
    required this.stock,
    required this.weight,
    required this.color,
    required this.rating,
    required this.reviewsCount,
    required this.discountPercentage,
    required this.sellerId,
    required this.categories,
  });

  factory ProductItemModel.fromJson(Map<String, dynamic> json) {
    return ProductItemModel(
      id: json['id'] as String,
      productCode: json['productCode'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      arabicName: (json['arabicName'] ?? json['nameArabic']) as String,
      arabicDescription:
          (json['arabicDescription'] ?? json['descriptionArabic']) as String,
      coverPictureUrl: json['coverPictureUrl'] as String,
      productPictures:
          (json['productPictures'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          (json['pictures'] as List?)
              ?.map((e) => (e as Map<String, dynamic>)['pictureUrl'] as String)
              .toList() ??
          const [],
      price: (json['price'] as num).toDouble(),
      stock: (json['stock'] as num).toInt(),
      weight: (json['weight'] as num).toDouble(),
      color: json['color'] as String,
      rating: (json['rating'] ?? 0.0 as num).toDouble(),
      reviewsCount: (json['reviewsCount'] ?? 0),
      discountPercentage: (json['discountPercentage'] as num).toInt(),
      sellerId: json['sellerId'] as String,
      categories:
          (json['categories'] as List?)
              ?.map(
                (e) => e is String
                    ? e
                    : (e as Map<String, dynamic>)['name'] as String,
              )
              .toList() ??
          const [],
    );
  }
}

class PaginatedProductsModel {
  final List<ProductItemModel> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final bool hasNextPage;
  final bool hasPreviousPage;

  PaginatedProductsModel({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.hasNextPage,
    required this.hasPreviousPage,
  });

  factory PaginatedProductsModel.fromJson(Map<String, dynamic> json) {
    return PaginatedProductsModel(
      items: (json['items'] as List)
          .map((e) => ProductItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      totalCount: (json['totalCount'] as num).toInt(),
      hasNextPage: json['hasNextPage'] as bool,
      hasPreviousPage: json['hasPreviousPage'] as bool,
    );
  }
}
