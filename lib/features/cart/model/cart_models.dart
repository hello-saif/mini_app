import 'package:mini_app/features/home/model/product_models.dart';

class CartItemModel {
  const CartItemModel({required this.product, this.quantity = 1});

  final ProductModel product;
  final int quantity;

  double get lineTotal =>
      (product.discountedPrice * quantity * 100).round() / 100;

  CartItemModel copyWith({int? quantity}) =>
      CartItemModel(product: product, quantity: quantity ?? this.quantity);

  factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(
        product: ProductModel.fromJson(json['product'] as Map<String, dynamic>),
        quantity: (json['quantity'] as num).toInt(),
      );

  Map<String, dynamic> toJson() =>
      {'product': product.toJson(), 'quantity': quantity};
}

class CartModel {
  const CartModel({required this.items});

  static const deliveryCharge = 5.0;

  final List<CartItemModel> items;

  bool get isEmpty => items.isEmpty;
  int get itemCount => items.fold(0, (s, i) => s + i.quantity);

  double get subtotal =>
      (items.fold<double>(0, (s, i) => s + i.lineTotal) * 100).round() / 100;
  double get delivery => items.isEmpty ? 0 : deliveryCharge;
  double get total => subtotal + delivery;

  int quantityOf(int productId) {
    final i = items.indexWhere((e) => e.product.id == productId);
    return i == -1 ? 0 : items[i].quantity;
  }
}
