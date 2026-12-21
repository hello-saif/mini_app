import 'package:flutter/material.dart';
import 'package:mini_app/features/cart/presentation/widget/cart_tile.dart';
import 'package:mini_app/network/api_access.dart';
import 'package:mini_app/common_widget/state_view.dart';
import 'package:mini_app/features/cart/model/cart_models.dart';
import 'package:mini_app/features/cart/presentation/checkout_screen.dart';
import 'package:mini_app/helpers/format.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<CartModel>(
      stream: AppRx.cart.stream,
      initialData: AppRx.cart.stream.value,
      builder: (context, snap) {
        final cart = snap.data ?? const CartModel(items: []);
        final theme = Theme.of(context);
        return Scaffold(
          appBar: AppBar(title: const Text('Your Cart')),
          body: cart.isEmpty
              ? const Center(
                  child: StateView(
                    icon: Icons.shopping_cart_outlined,
                    title: 'Your cart is empty',
                    message: 'Add some products to get started.',
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: cart.items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) {
                    final item = cart.items[i];
                    final product = item.product;
                    return CartTile(
                      imageUrl: product.thumbnail,
                      title: product.title,
                      unitPrice: product.discountedPrice,
                      quantity: item.quantity,
                      lineTotal: item.lineTotal,
                      canIncrement: item.quantity < product.stock,
                      onIncrement: () => AppRx.cart.increment(product.id),
                      onDecrement: () => AppRx.cart.decrement(product.id),
                      onRemove: () => AppRx.cart.remove(product.id),
                    );
                  },
                ),
          bottomNavigationBar: cart.isEmpty
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Grand total',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              money(cart.subtotal),
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(52),
                          ),
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const CheckoutScreen(),
                            ),
                          ),
                          child: const Text('Checkout'),
                        ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
