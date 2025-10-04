import 'package:flutter/material.dart';

class ProductDetailFilterSection extends StatelessWidget {
  final List<String> manufacturers;
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  const ProductDetailFilterSection({
    required this.manufacturers,
    required this.selected,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Производитель",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Wrap(
          spacing: 8,
          children: manufacturers.map((m) {
            final isSelected = selected.contains(m);
            return FilterChip(
              label: Text(m),
              selected: isSelected,
              onSelected: (selectedNow) {
                final newList = List<String>.from(selected);
                if (selectedNow) {
                  newList.add(m);
                } else {
                  newList.remove(m);
                }
                onChanged(newList);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
