import 'package:mini_app/features/home/model/product_models.dart';
import 'product_list_api.dart';
import '../paged_product_rx.dart';

final class ProductListRX extends PagedProductRX {
  final api = ProductListApi.instance;

  ProductListRX({required super.empty, required super.dataFetcher});

  @override
  Future<ProductListResponseModel> fetchPage(int skip) =>
      api.productListApi(limit: PagedProductRX.pageSize, skip: skip);
}
