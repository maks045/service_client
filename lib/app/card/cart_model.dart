import 'package:flutter/material.dart';
import 'package:service_client/core/presentation/buttons/circle_button.dart';

class CartItem extends StatelessWidget {
  final String image;
  final String shopName;
  final String price;
  final String title;
  final String subtitle;
  final int count;
  final ValueChanged<int> onCountChanged;

  const CartItem({
    super.key,
    required this.image,
    required this.shopName,
    required this.price,
    required this.title,
    required this.subtitle,
    required this.count,
    required this.onCountChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  price,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(title),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          CircleButton(
                            icon: Icons.remove,
                            onTap: () =>
                                onCountChanged((count > 0) ? count - 1 : 0),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              '$count',
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                          CircleButton(
                            icon: Icons.add,
                            isFocusBorderBlue: true,
                            onTap: () => onCountChanged(count + 1),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.delete_outline_outlined),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
