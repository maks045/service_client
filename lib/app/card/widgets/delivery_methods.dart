import 'package:flutter/material.dart';

class DeliveryMethods extends StatelessWidget {
  const DeliveryMethods({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Способ доставки',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.location_on_outlined),
            title: const Text(
              'Доставка курьером',
              style: TextStyle(fontSize: 14),
            ),
            subtitle: const Text(
              'от 300 с, 1-2 дня',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
            trailing: Radio(value: 1, groupValue: 1, onChanged: (v) {}),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.store_mall_directory_outlined),
            title: const Text('Самовывоз', style: TextStyle(fontSize: 14)),
            subtitle: const Text(
              'Бесплатно, 1-2 дня',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
            trailing: Radio(value: 2, groupValue: 1, onChanged: (v) {}),
          ),
        ),
      ],
    );
  }
}
