import 'package:flutter/material.dart';

class AddToCartBar extends StatelessWidget {
  const AddToCartBar({
    super.key,
    required this.isEnabled,
    required this.quantityInCart,
    required this.onPressed,
  });

  final bool isEnabled;
  final int quantityInCart;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final label = quantityInCart > 0
        ? 'Add to cart ($quantityInCart in cart)'
        : 'Add to cart';

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: FilledButton.icon(
          onPressed: isEnabled ? onPressed : null,
          icon: const Icon(Icons.add_shopping_cart),
          label: Text(label),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
        ),
      ),
    );
  }
}
