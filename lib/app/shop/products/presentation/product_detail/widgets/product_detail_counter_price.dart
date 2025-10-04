import 'package:flutter/material.dart';
import 'product_detail_counter_widget.dart';

class ProductDetailCounterPrice extends StatelessWidget {
  final int count;
  final ValueChanged<int> onChanged;

  const ProductDetailCounterPrice({
    required this.count,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CounterWidget(count: count, onChanged: onChanged),
        const Spacer(),
        const Text(
          '45 с',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
