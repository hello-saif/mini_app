import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/network/dio/dio.dart';
import 'package:mini_app/network/endpoints.dart';
import 'package:mini_app/network/exception_handler/data_source.dart';

final class ProductDetailsApi {
  static final ProductDetailsApi _singleton = ProductDetailsApi._internal();
  ProductDetailsApi._internal();
  static ProductDetailsApi get instance => _singleton;

  Future<ProductModel> productDetailsApi(int id) async {
    try {
      Response response = await getHttp(Endpoints.productDetails(id));
      if (response.statusCode == 200) {
        return ProductModel.fromRawJson(json.encode(response.data));
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
