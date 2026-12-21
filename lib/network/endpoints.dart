class Endpoints {
  Endpoints._();

  static const String baseUrl = 'https://dummyjson.com';

  static String products({int limit = 10, int skip = 0}) =>
      '$baseUrl/products?limit=$limit&skip=$skip';

  static String searchProducts(String q, {int limit = 10, int skip = 0}) =>
      '$baseUrl/products/search?q=${Uri.encodeQueryComponent(q)}&limit=$limit&skip=$skip';

  static String categories() => '$baseUrl/products/categories';

  static String productsByCategory(String slug, {int limit = 10, int skip = 0}) =>
      '$baseUrl/products/category/${Uri.encodeComponent(slug)}?limit=$limit&skip=$skip';

  static String productDetails(int id) => '$baseUrl/products/$id';
}
