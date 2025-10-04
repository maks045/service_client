import 'package:flutter/material.dart';
import 'product_detail_counter_widget.dart';

class ProductDetailItem extends StatelessWidget {
  final String title;
  final String price;
  final String image;
  final int count;
  final ValueChanged<int> onCountChanged;

  const ProductDetailItem({
    required this.title,
    required this.price,
    required this.image,
    required this.count,
    required this.onCountChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 8),
      color: Colors.grey.shade300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(price),
          Text(title),
          CounterWidget(count: count, onChanged: onCountChanged),
        ],
      ),
    );
  }
}
