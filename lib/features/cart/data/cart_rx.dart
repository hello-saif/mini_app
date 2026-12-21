import 'package:mini_app/features/cart/data/cart_storage.dart';
import 'package:mini_app/features/cart/model/cart_models.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/network/rx_base.dart';
import 'package:rxdart/rxdart.dart';

final class CartRX extends RxResponseInt<CartModel> {
  CartRX(CartStorage storage)
      : _storage = storage,
        super(
          empty: const CartModel(items: []),
          dataFetcher:
              BehaviorSubject<CartModel>.seeded(CartModel(items: storage.load())),
        );

  final CartStorage _storage;

  CartModel get current => dataFetcher.value;

  bool add(ProductModel product) {
    final items = List<CartItemModel>.of(current.items);
    final i = items.indexWhere((e) => e.product.id == product.id);
    if (i == -1) {
      if (product.stock < 1) return false;
      items.add(CartItemModel(product: product));
    } else {
      if (items[i].quantity >= product.stock) return false;
      items[i] = items[i].copyWith(quantity: items[i].quantity + 1);
    }
    _update(items);
    return true;
  }

  void increment(int productId) {
    final items = List<CartItemModel>.of(current.items);
    final i = items.indexWhere((e) => e.product.id == productId);
    if (i == -1 || items[i].quantity >= items[i].product.stock) return;
    items[i] = items[i].copyWith(quantity: items[i].quantity + 1);
    _update(items);
  }

  void decrement(int productId) {
    final items = List<CartItemModel>.of(current.items);
    final i = items.indexWhere((e) => e.product.id == productId);
    if (i == -1) return;
    if (items[i].quantity <= 1) {
      items.removeAt(i);
    } else {
      items[i] = items[i].copyWith(quantity: items[i].quantity - 1);
    }
    _update(items);
  }

  void remove(int productId) =>
      _update(current.items.where((e) => e.product.id != productId).toList());

  void clear() => _update([]);

  void _update(List<CartItemModel> items) {
    _storage.save(items);
    handleSuccessWithReturn(CartModel(items: items));
  }

  @override
  handleErrorWithReturn(dynamic error) => false;
}
