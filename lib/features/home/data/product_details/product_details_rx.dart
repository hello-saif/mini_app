import 'dart:developer';

import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/network/rx_base.dart';
import 'product_details_api.dart';

final class ProductDetailsRX extends RxResponseInt<ProductModel> {
  final api = ProductDetailsApi.instance;

  ProductDetailsRX({required super.empty, required super.dataFetcher});

  Future<void> productDetailsRX(int id) async {
    try {
      ProductModel data = await api.productDetailsApi(id);
      handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  // Silent: the screen already shows the product received from the list.
  @override
  handleErrorWithReturn(dynamic error) {
    log(error.toString());
    return false;
  }
}
