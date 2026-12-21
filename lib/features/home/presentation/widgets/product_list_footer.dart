import 'package:flutter/material.dart';

class ProductListFooter extends StatelessWidget {
  const ProductListFooter({
    super.key,
    required this.isLoadingMore,
    required this.loadMoreFailed,
    required this.onRetry,
  });

  final bool isLoadingMore;
  final bool loadMoreFailed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (loadMoreFailed) {
      return Padding(
        padding: const EdgeInsets.all(8),
        child: Center(
          child: TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text("Couldn't load more. Retry"),
          ),
        ),
      );
    }

    return const SizedBox(height: 16);
  }
}
