import 'package:flutter/material.dart';
import '../../widgets/category_chip.dart';
import '../../providers/quote_provider.dart';

class CategoryFilter extends StatelessWidget {
  final QuoteProvider provider;
  const CategoryFilter({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          CategoryChip(
            label: 'All',
            isSelected: provider.selectedCategory == null,
            onTap: () => provider.setCategory(null),
          ),
          const SizedBox(width: 8),
          ...provider.categories.map(
                (cat) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: CategoryChip(
                label: cat,
                isSelected: provider.selectedCategory == cat,
                onTap: () => provider.setCategory(cat),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
