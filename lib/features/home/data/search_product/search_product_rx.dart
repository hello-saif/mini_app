import 'dart:async';

import 'package:mini_app/features/home/model/product_models.dart';
import 'search_product_api.dart';
import '../paged_product_rx.dart';

final class SearchProductRX extends PagedProductRX {
  final api = SearchProductApi.instance;

  SearchProductRX({required super.empty, required super.dataFetcher});

  String _query = '';
  Timer? _debounce;

  String get query => _query;

  /// Hook this to TextField.onChanged. Calls the API 400 ms after typing stops.
  void onQueryChanged(String text) {
    _debounce?.cancel();
    final q = text.trim();
    if (q.isEmpty) {
      clear();
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (q == _query) return;
      _query = q;
      fetchFirstPage();
    });
  }

  /// Cancel pending search and forget the query.
  void clear() {
    _debounce?.cancel();
    _query = '';
    reset();
  }

  @override
  Future<ProductListResponseModel> fetchPage(int skip) =>
      api.searchApi(_query, limit: PagedProductRX.pageSize, skip: skip);

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
