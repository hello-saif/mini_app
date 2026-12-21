import 'package:mini_app/features/home/model/product_models.dart';
import 'category_product_api.dart';
import 'paged_product_rx.dart';

final class CategoryProductRX extends PagedProductRX {
  final api = CategoryProductApi.instance;

  CategoryProductRX({required super.empty, required super.dataFetcher});

  String _slug = '';

  /// Chip tap: load first page of that category.
  Future<void> selectCategory(String slug) {
    _slug = slug;
    return fetchFirstPage();
  }

  @override
  Future<ProductListResponseModel> fetchPage(int skip) =>
      api.categoryProductApi(_slug, limit: PagedProductRX.pageSize, skip: skip);
}
