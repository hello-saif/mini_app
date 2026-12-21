import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/network/dio/dio.dart';
import 'package:mini_app/network/endpoints.dart';
import 'package:mini_app/network/exception_handler/data_source.dart';

final class CategoryApi {
  static final CategoryApi _singleton = CategoryApi._internal();
  CategoryApi._internal();
  static CategoryApi get instance => _singleton;

  Future<List<CategoryModel>> categoryApi() async {
    try {
      Response response = await getHttp(Endpoints.categories());
      if (response.statusCode == 200) {
        return categoryListFromRawJson(json.encode(response.data));
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
