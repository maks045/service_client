import 'package:flutter/material.dart';
import 'product_detail_item.dart';

class ProductDetailProductList extends StatelessWidget {
  final String title;
  final List<int> counts;
  final void Function(int index, int val) onChanged;

  const ProductDetailProductList({
    required this.title,
    required this.counts,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: counts.length,
            itemBuilder: (context, index) {
              return ProductDetailItem(
                title: "Рейка 30х60   5 шт",
                price: "45 с",
                image: 'assets/images/img4.jpg',
                count: counts[index],
                onCountChanged: (val) => onChanged(index, val),
              );
            },
          ),
        ),
      ],
    );
  }
}
