import 'package:flutter/material.dart';

class ProductDetailDescription extends StatelessWidget {
  const ProductDetailDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Характеристика и описание",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text('Артикул: 1234567890'),
        Text('Кол-во предметов в упаковке: 20 шт'),
        Text('Размер бруса ВхШхД (мм): 10х40х6000'),
      ],
    );
  }
}
