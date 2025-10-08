class CategoryItemModel {
  final String id;
  final String name;
  final String description;
  final String coverPictureUrl;

  CategoryItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.coverPictureUrl,
  });

  factory CategoryItemModel.fromJson(Map<String, dynamic> json) {
    return CategoryItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: (json['description'] ?? '') as String,
      coverPictureUrl: (json['coverPictureUrl'] ?? '') as String,
    );
  }
}

class PaginatedCategoriesModel {
  final List<CategoryItemModel> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final bool hasNextPage;
  final bool hasPreviousPage;

  PaginatedCategoriesModel({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.hasNextPage,
    required this.hasPreviousPage,
  });

  factory PaginatedCategoriesModel.fromJson(Map<String, dynamic> json) {
    // Some APIs return an object with `categories` list or `items`. Try both.
    final rawItems = (json['items'] ?? json['categories'] ?? []) as List;
    return PaginatedCategoriesModel(
      items: rawItems
          .map((e) => CategoryItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? rawItems.length,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? rawItems.length,
      hasNextPage: json['hasNextPage'] as bool? ?? false,
      hasPreviousPage: json['hasPreviousPage'] as bool? ?? false,
    );
  }
}
