import 'package:flutter/material.dart';
import 'package:mini_app/common_widget/cart_badge_button.dart';
import 'package:mini_app/features/cart/model/cart_models.dart';
import 'package:mini_app/features/cart/presentation/cart_screen.dart';
import 'package:mini_app/features/home/data/product_details/product_details_rx.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/features/product_details/presentation/widget/add_to_cart_bar.dart';
import 'package:mini_app/features/product_details/presentation/widget/product_image_gallery.dart';
import 'package:mini_app/features/product_details/presentation/widget/product_info.dart';
import 'package:mini_app/network/api_access.dart';
import 'package:rxdart/rxdart.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});
  final ProductModel product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late final ProductDetailsRX rx = ProductDetailsRX(
    empty: widget.product,
    dataFetcher: BehaviorSubject<ProductModel>.seeded(widget.product),
  );

  @override
  void initState() {
    super.initState();
    rx.productDetailsRX(widget.product.id);
  }

  void onAddPressed(ProductModel product) {
    final added = AppRx.cart.add(product);
    final messenger = ScaffoldMessenger.of(context);

    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          added ? 'Added to cart' : 'Only ${product.stock} available in stock',
        ),
        action: added
            ? SnackBarAction(
                label: 'VIEW CART',
                onPressed: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const CartScreen())),
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ProductModel>(
      stream: rx.stream,
      initialData: widget.product,
      builder: (context, snapshot) {
        final product = snapshot.data ?? widget.product;

        return Scaffold(
          appBar: AppBar(
            title: Text(product.title, overflow: TextOverflow.ellipsis),
            actions: const [CartBadgeButton()],
          ),
          body: ListView(
            children: [
              ProductImageGallery(product: product),
              ProductInfo(product: product),
            ],
          ),
          bottomNavigationBar: StreamBuilder<CartModel>(
            stream: AppRx.cart.stream,
            initialData: AppRx.cart.stream.value,
            builder: (context, cartSnapshot) {
              final inCart = cartSnapshot.data?.quantityOf(product.id) ?? 0;

              return AddToCartBar(
                isEnabled: product.stock > 0,
                quantityInCart: inCart,
                onPressed: () => onAddPressed(product),
              );
            },
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    rx.dispose();
    super.dispose();
  }
}
