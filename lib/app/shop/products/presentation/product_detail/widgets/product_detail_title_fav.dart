import 'package:flutter/material.dart';

class ProductDetailTitleFav extends StatelessWidget {
  const ProductDetailTitleFav({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Text(
          'Рейка деревянная 10х40',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Spacer(),
        Icon(Icons.favorite_border),
      ],
    );
  }
}
