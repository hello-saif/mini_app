import 'package:flutter/material.dart';
import 'package:mini_app/network/api_access.dart';
import 'package:mini_app/features/home/model/product_models.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key, required this.selectedSlug, required this.onSelected});

  final String? selectedSlug;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<CategoryModel>>(
      stream: AppRx.category.stream,
      builder: (context, snap) {
        final cats = snap.data ?? const <CategoryModel>[];
        return SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: cats.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final slug = i == 0 ? null : cats[i - 1].slug;
              final label = i == 0 ? 'All' : cats[i - 1].name;
              return Center(
                child: ChoiceChip(
                  label: Text(label),
                  selected: selectedSlug == slug,
                  onSelected: (_) => onSelected(slug),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
