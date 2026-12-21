import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/network/dio/dio.dart';
import 'package:mini_app/network/endpoints.dart';
import 'package:mini_app/network/exception_handler/data_source.dart';

final class SearchProductApi {
  static final SearchProductApi _singleton = SearchProductApi._internal();
  SearchProductApi._internal();
  static SearchProductApi get instance => _singleton;

  Future<ProductListResponseModel> searchApi(String q, {int limit = 10, int skip = 0}) async {
    try {
      Response response = await getHttp(Endpoints.searchProducts(q, limit: limit, skip: skip));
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
