import 'dart:convert';

class ProductModel {
  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.thumbnail,
    required this.images,
    this.brand,
  });

  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String? brand;
  final String thumbnail;
  final List<String> images;

  bool get hasDiscount => discountPercentage > 0;

  /// Price after discount, rounded to cents.
  double get discountedPrice =>
      (price * (1 - discountPercentage / 100) * 100).round() / 100;

  List<String> get gallery => images.isNotEmpty ? images : [thumbnail];

  factory ProductModel.empty() => const ProductModel(
        id: 0,
        title: '',
        description: '',
        category: '',
        price: 0,
        discountPercentage: 0,
        rating: 0,
        stock: 0,
        thumbnail: '',
        images: [],
      );

  factory ProductModel.fromRawJson(String str) =>
      ProductModel.fromJson(json.decode(str) as Map<String, dynamic>);

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: (json['id'] as num).toInt(),
        title: json['title'] as String? ?? '',
        description: json['description'] as String? ?? '',
        category: json['category'] as String? ?? '',
        price: (json['price'] as num?)?.toDouble() ?? 0,
        discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
        rating: (json['rating'] as num?)?.toDouble() ?? 0,
        stock: (json['stock'] as num?)?.toInt() ?? 0,
        brand: json['brand'] as String?,
        thumbnail: json['thumbnail'] as String? ?? '',
        images: (json['images'] as List?)?.map((e) => e.toString()).toList() ??
            const [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'price': price,
        'discountPercentage': discountPercentage,
        'rating': rating,
        'stock': stock,
        'brand': brand,
        'thumbnail': thumbnail,
        'images': images,
      };
}

/// One "page state" of a product feed. Besides the accumulated products it
/// carries UI flags so a single stream can drive loading / loaded / footer.
class ProductListResponseModel {
  const ProductListResponseModel({
    required this.products,
    required this.total,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
  });

  final List<ProductModel> products;
  final int total;
  final bool isLoading;
  final bool isLoadingMore;
  final bool loadMoreFailed;

  factory ProductListResponseModel.empty() =>
      const ProductListResponseModel(products: [], total: 0);

  factory ProductListResponseModel.loading() =>
      const ProductListResponseModel(products: [], total: 0, isLoading: true);

  factory ProductListResponseModel.fromRawJson(String str) =>
      ProductListResponseModel.fromJson(json.decode(str) as Map<String, dynamic>);

  factory ProductListResponseModel.fromJson(Map<String, dynamic> json) {
    final items = (json['products'] as List)
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return ProductListResponseModel(
      products: items,
      total: (json['total'] as num?)?.toInt() ?? items.length,
    );
  }
}

class CategoryModel {
  const CategoryModel({required this.slug, required this.name});
  final String slug;
  final String name;

  /// API returns objects ({slug, name, url}) or plain strings; both handled.
  factory CategoryModel.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return CategoryModel(
        slug: json['slug'] as String? ?? '',
        name: json['name'] as String? ?? json['slug'] as String? ?? '',
      );
    }
    final s = json.toString();
    return CategoryModel(
      slug: s,
      name: s
          .split('-')
          .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
          .join(' '),
    );
  }
}

List<CategoryModel> categoryListFromRawJson(String str) =>
    (json.decode(str) as List).map(CategoryModel.fromJson).toList();
