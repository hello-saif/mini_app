import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/network/dio/dio.dart';
import 'package:mini_app/network/endpoints.dart';
import 'package:mini_app/network/exception_handler/data_source.dart';

final class ProductListApi {
  static final ProductListApi _singleton = ProductListApi._internal();
  ProductListApi._internal();
  static ProductListApi get instance => _singleton;

  Future<ProductListResponseModel> productListApi({int limit = 10, int skip = 0}) async {
    try {
      Response response = await getHttp(Endpoints.products(limit: limit, skip: skip));
      if (response.statusCode == 200) {
        return ProductListResponseModel.fromRawJson(json.encode(response.data));
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
