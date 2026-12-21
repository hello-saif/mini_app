import 'package:mini_app/features/cart/data/cart_storage.dart';
import 'package:mini_app/features/cart/data/cart_rx.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/features/home/data/category_product/category_product_rx.dart';
import 'package:mini_app/features/home/data/category/category_rx.dart';
import 'package:mini_app/features/home/data/product_list/product_list_rx.dart';
import 'package:mini_app/features/home/data/search_product/search_product_rx.dart';
import 'package:mini_app/features/theme/theme_rx.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppRx {
  AppRx._();

  static late CartRX cart;
  static late ThemeRX theme;

  static final productList = ProductListRX(
    empty: ProductListResponseModel.empty(),
    dataFetcher: BehaviorSubject<ProductListResponseModel>(),
  );
  static final search = SearchProductRX(
    empty: ProductListResponseModel.empty(),
    dataFetcher: BehaviorSubject<ProductListResponseModel>(),
  );
  static final categoryProduct = CategoryProductRX(
    empty: ProductListResponseModel.empty(),
    dataFetcher: BehaviorSubject<ProductListResponseModel>(),
  );
  static final category = CategoryRX(
    empty: const [],
    dataFetcher: BehaviorSubject<List<CategoryModel>>(),
  );

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    cart = CartRX(CartStorage(prefs));
    theme = ThemeRX(prefs);
  }
}
