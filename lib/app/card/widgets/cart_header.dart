import 'package:flutter/material.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Column(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(4),
                  ),
                  onPressed: () {},
                  child: const SizedBox.shrink(),
                ),
                const Text('Все'),
              ],
            ),
            const Text('Товаров: 3', style: TextStyle(fontSize: 16)),
          ],
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.delete_outline_outlined),
        ),
      ],
    );
  }
}
