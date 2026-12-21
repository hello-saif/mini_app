import 'dart:convert';

import 'package:mini_app/features/cart/model/cart_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartStorage {
  CartStorage(this._prefs);
  final SharedPreferences _prefs;
  static const _key = 'cart_items';

  List<CartItemModel> load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List)
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> save(List<CartItemModel> items) => _prefs.setString(
      _key, jsonEncode(items.map((e) => e.toJson()).toList()));
}
