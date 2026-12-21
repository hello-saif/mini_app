import 'package:flutter/material.dart';
import 'package:mini_app/network/api_access.dart';
import 'package:mini_app/features/cart/model/cart_models.dart';
import 'package:mini_app/features/cart/presentation/cart_screen.dart';

class CartBadgeButton extends StatelessWidget {
  const CartBadgeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<CartModel>(
      stream: AppRx.cart.stream,
      initialData: AppRx.cart.stream.value,
      builder: (context, snap) {
        final count = snap.data?.itemCount ?? 0;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Badge(
            isLabelVisible: count > 0,
            label: Text('$count'),
            offset: const Offset(-4, 4),
            child: IconButton(
              tooltip: 'Cart',
              icon: const Icon(Icons.shopping_cart_outlined),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CartScreen()),
              ),
            ),
          ),
        );
      },
    );
  }
}
