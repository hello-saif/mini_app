import 'package:flutter/material.dart';
import 'package:mini_app/features/cart/presentation/widget/summary_row.dart';
import 'package:mini_app/network/api_access.dart';
import 'package:mini_app/features/cart/model/cart_models.dart';
import 'package:mini_app/features/cart/presentation/order_success_screen.dart';
import 'package:mini_app/helpers/format.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StreamBuilder<CartModel>(
      stream: AppRx.cart.stream,
      initialData: AppRx.cart.stream.value,
      builder: (context, snap) {
        final cart = snap.data ?? const CartModel(items: []);
        return Scaffold(
          appBar: AppBar(title: const Text('Checkout')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Order summary', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              for (final item in cart.items)
                SummaryRow(
                  label: '${item.product.title} × ${item.quantity}',
                  value: money(item.lineTotal),
                ),
              const Divider(height: 32),
              SummaryRow(label: 'Subtotal', value: money(cart.subtotal)),
              SummaryRow(label: 'Delivery', value: money(cart.delivery)),
              const Divider(height: 24),
              SummaryRow(
                label: 'Total',
                value: money(cart.total),
                isBold: true,
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
                onPressed: cart.isEmpty
                    ? null
                    : () {
                        AppRx.cart.clear();
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) => const OrderSuccessScreen(),
                          ),
                          (route) => route.isFirst,
                        );
                      },
                child: const Text('Place Order'),
              ),
            ),
          ),
        );
      },
    );
  }
}
