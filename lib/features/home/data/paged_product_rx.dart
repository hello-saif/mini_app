import 'dart:developer';

import 'package:mini_app/features/home/model/product_models.dart';
import 'package:mini_app/helpers/api_error.dart';
import 'package:mini_app/helpers/toast.dart';
import 'package:mini_app/network/rx_base.dart';

/// Shared pagination logic (10 items per page) for the product list,
/// search and category-product RX classes.
abstract class PagedProductRX extends RxResponseInt<ProductListResponseModel> {
  PagedProductRX({required super.empty, required super.dataFetcher});

  static const pageSize = 10;

  final List<ProductModel> _items = [];
  int _total = 0;
  int _requestId = 0;
  bool _loadingMore = false;
  bool _moreFailed = false;

  /// Implemented by each feed: fetch one page starting at [skip].
  Future<ProductListResponseModel> fetchPage(int skip);

  bool get hasMore => _items.length < _total;

  void _emit({bool loading = false, bool loadingMore = false, bool moreFailed = false}) {
    handleSuccessWithReturn(ProductListResponseModel(
      products: List.of(_items),
      total: _total,
      isLoading: loading,
      isLoadingMore: loadingMore,
      loadMoreFailed: moreFailed,
    ));
  }

  /// First load / retry (showLoading = true) or pull-to-refresh (false).
  Future<void> fetchFirstPage({bool showLoading = true}) async {
    final id = ++_requestId;
    _loadingMore = false;
    _moreFailed = false;
    if (showLoading) {
      _items.clear();
      _total = 0;
      _emit(loading: true);
    }
    try {
      final page = await fetchPage(0);
      if (id != _requestId) return;
      _items
        ..clear()
        ..addAll(page.products);
      _total = page.total;
      _emit();
    } catch (error) {
      if (id != _requestId) return;
      handleErrorWithReturn(error);
    }
  }

  /// Call when the user scrolls near the bottom.
  Future<void> loadMore({bool manual = false}) async {
    if (_loadingMore || !hasMore || _items.isEmpty) return;
    if (_moreFailed && !manual) return;
    final id = _requestId;
    _loadingMore = true;
    _moreFailed = false;
    _emit(loadingMore: true);
    try {
      final page = await fetchPage(_items.length);
      if (id != _requestId) return;
      _items.addAll(page.products);
      _total = page.total;
      _loadingMore = false;
      _emit();
    } catch (error) {
      if (id != _requestId) return;
      _loadingMore = false;
      _moreFailed = true;
      _emit(moreFailed: true);
      ToastUtil.showShortToast(apiErrorMessage(error));
    }
  }

  /// Drop everything and invalidate in-flight requests.
  void reset() {
    _requestId++;
    _items.clear();
    _total = 0;
    _loadingMore = false;
    _moreFailed = false;
    handleSuccessWithReturn(ProductListResponseModel.empty());
  }

  @override
  handleErrorWithReturn(dynamic error) {
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
