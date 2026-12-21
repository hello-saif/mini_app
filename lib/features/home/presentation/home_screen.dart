import 'package:flutter/material.dart';
import 'package:mini_app/features/home/presentation/widgets/product_list_footer.dart';
import 'package:mini_app/network/api_access.dart';
import 'package:mini_app/common_widget/cart_badge_button.dart';
import 'package:mini_app/common_widget/shimmer_widgets.dart';
import 'package:mini_app/common_widget/state_view.dart';
import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/features/home/data/paged_product_rx.dart';
import 'package:mini_app/features/home/presentation/widgets/category_chips.dart';
import 'package:mini_app/features/home/presentation/widgets/product_card.dart';
import 'package:mini_app/features/product_details/presentation/product_details_screen.dart';
import 'package:mini_app/helpers/api_error.dart';

enum FeedMode { all, category, search }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController searchController = TextEditingController();
  ScrollController scrollController = ScrollController();
  FeedMode _mode = FeedMode.all;
  String? slug;

  PagedProductRX get _active {
    switch (_mode) {
      case FeedMode.all:
        return AppRx.productList;
      case FeedMode.category:
        return AppRx.categoryProduct;
      case FeedMode.search:
        return AppRx.search;
    }
  }

  @override
  void initState() {
    super.initState();
    scrollController.addListener(onScroll);
    AppRx.productList.fetchFirstPage();
    AppRx.category.categoryRX();
  }

  void onScroll() {
    if (!scrollController.hasClients) return;
    final pos = scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 300) _active.loadMore();
  }

  void onSearchChanged(String text) {
    AppRx.search.onQueryChanged(text);
    setState(() {
      slug = null;
      _mode = text.trim().isEmpty ? FeedMode.all : FeedMode.search;
    });
  }

  void clearSearch() {
    searchController.clear();
    onSearchChanged('');
  }

  void onChip(String? slug) {
    searchController.clear();
    AppRx.search.clear();
    if (slug == null) {
      setState(() {
        slug = null;
        _mode = FeedMode.all;
      });
    } else {
      AppRx.categoryProduct.selectCategory(slug);
      setState(() {
        slug = slug;
        _mode = FeedMode.category;
      });
    }
  }

  Future<void> refresh() async {
    if (!AppRx.category.stream.hasValue) AppRx.category.categoryRX();
    await _active.fetchFirstPage(showLoading: false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final active = _active;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Shop'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
            onPressed: () => AppRx.theme.setDark(!isDark),
          ),
          const CartBadgeButton(),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: searchController,
              builder: (_, value, __) => TextField(
                controller: searchController,
                textInputAction: TextInputAction.search,
                onChanged: onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Search products',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: value.text.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: clearSearch,
                        ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
          CategoryChips(selectedSlug: slug, onSelected: onChip),
          Expanded(
            child: StreamBuilder<ProductListResponseModel>(
              stream: active.stream,
              builder: (context, snap) {
                if (snap.hasError) {
                  final offline = isNoInternet(snap.error);
                  return refreshable(
                    StateView(
                      icon: offline ? Icons.wifi_off : Icons.error_outline,
                      title: offline
                          ? 'No internet connection'
                          : 'Something went wrong',
                      message: apiErrorMessage(snap.error),
                      actionLabel: 'Retry',
                      onAction: () => active.fetchFirstPage(),
                    ),
                  );
                }
                final data = snap.data;
                if (data == null || data.isLoading) {
                  return const ProductGridShimmer();
                }
                if (data.products.isEmpty) {
                  final q = AppRx.search.query;
                  return refreshable(
                    StateView(
                      icon: Icons.search_off,
                      title: 'No products found',
                      message: _mode == FeedMode.search && q.isNotEmpty
                          ? 'Nothing matched "$q".'
                          : 'There are no products here.',
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: refresh,
                  child: CustomScrollView(
                    controller: scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.all(12),
                        sliver: SliverGrid(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                childAspectRatio: 0.64,
                              ),
                          delegate: SliverChildBuilderDelegate((_, i) {
                            final product = data.products[i];
                            return ProductCard(
                              heroTag: 'product-${product.id}',
                              imageUrl: product.thumbnail,
                              title: product.title,
                              price: product.discountedPrice,
                              rating: product.rating,
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ProductDetailsScreen(product: product),
                                ),
                              ),
                            );
                          }, childCount: data.products.length),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: ProductListFooter(
                          isLoadingMore: data.isLoadingMore,
                          loadMoreFailed: data.loadMoreFailed,
                          onRetry: () => active.loadMore(manual: true),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget refreshable(Widget child) {
    return RefreshIndicator(
      onRefresh: refresh,
      child: LayoutBuilder(
        builder: (_, c) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: c.maxHeight),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    super.dispose();
  }
}
