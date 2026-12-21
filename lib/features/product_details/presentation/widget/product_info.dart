import 'package:flutter/material.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/helpers/format.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final brand = product.brand;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.title, style: textTheme.headlineSmall),
          if (brand != null && brand.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text('by $brand', style: textTheme.titleSmall),
          ],
          const SizedBox(height: 12),
          RatingStockRow(product: product),
          const SizedBox(height: 16),
          PriceRow(product: product),
          const SizedBox(height: 16),
          Text('Description', style: textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(product.description, style: textTheme.bodyLarge),
        ],
      ),
    );
  }
}

class RatingStockRow extends StatelessWidget {
  const RatingStockRow({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;
    final outOfStock = product.stock < 1;

    return Row(
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 20),
        const SizedBox(width: 4),
        Text(product.rating.toStringAsFixed(1)),
        const SizedBox(width: 16),
        Icon(
          Icons.inventory_2_outlined,
          size: 18,
          color: outOfStock ? errorColor : Colors.green,
        ),
        const SizedBox(width: 4),
        Text(
          outOfStock ? 'Out of stock' : 'In stock: ${product.stock}',
          style: TextStyle(color: outOfStock ? errorColor : null),
        ),
      ],
    );
  }
}

class PriceRow extends StatelessWidget {
  const PriceRow({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          money(product.discountedPrice),
          style: theme.textTheme.headlineMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (product.hasDiscount) ...[
          const SizedBox(width: 10),
          Text(
            money(product.price),
            style: theme.textTheme.titleMedium?.copyWith(
              decoration: TextDecoration.lineThrough,
              color: theme.colorScheme.outline,
            ),
          ),
          const SizedBox(width: 10),
          DiscountBadge(percent: product.discountPercentage),
        ],
      ],
    );
  }
}

class DiscountBadge extends StatelessWidget {
  const DiscountBadge({super.key, required this.percent});
  final double percent;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '-${percent.toStringAsFixed(0)}%',
        style: TextStyle(
          color: colors.onErrorContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
