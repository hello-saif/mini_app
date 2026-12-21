import 'dart:developer';

import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/network/rx_base.dart';
import 'category_api.dart';

final class CategoryRX extends RxResponseInt<List<CategoryModel>> {
  final api = CategoryApi.instance;

  CategoryRX({required super.empty, required super.dataFetcher});

  Future<void> categoryRX() async {
    try {
      List<CategoryModel> data = await api.categoryApi();
      handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  // No toast here: the product list already reports network problems and the
  // chip row simply falls back to "All".
  @override
  handleErrorWithReturn(dynamic error) {
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
