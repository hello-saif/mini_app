import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/network/dio/dio.dart';
import 'package:mini_app/network/endpoints.dart';
import 'package:mini_app/network/exception_handler/data_source.dart';

final class CategoryProductApi {
  static final CategoryProductApi _singleton = CategoryProductApi._internal();
  CategoryProductApi._internal();
  static CategoryProductApi get instance => _singleton;

  Future<ProductListResponseModel> categoryProductApi(String slug, {int limit = 10, int skip = 0}) async {
    try {
      Response response = await getHttp(Endpoints.productsByCategory(slug, limit: limit, skip: skip));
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
