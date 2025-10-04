import 'package:flutter/material.dart';

class ProductDetailChoiceSection extends StatelessWidget {
  final String title;
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelect;

  const ProductDetailChoiceSection({
    required this.title,
    required this.options,
    required this.selected,
    required this.onSelect,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Wrap(
          spacing: 8,
          children: options.map((opt) {
            return ChoiceChip(
              label: Text(opt),
              selected: selected == opt,
              onSelected: (_) => onSelect(opt),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
