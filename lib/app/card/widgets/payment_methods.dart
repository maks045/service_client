import 'package:flutter/material.dart';

class PaymentMethods extends StatelessWidget {
  const PaymentMethods({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const Text(
          'Способ оплаты',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.money),
            title: const Text(
              'Оплата наличными курьеру',
              style: TextStyle(fontSize: 14),
            ),
            subtitle: const Text(
              'Оплата при получении заказа',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
            trailing: Radio(value: 1, groupValue: 1, onChanged: (v) {}),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.credit_card),
            title: const Text(
              'Оплата картой онлайн',
              style: TextStyle(fontSize: 14),
            ),
            subtitle: const Text(
              'Оплата картой при оформлении заказа',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
            trailing: Radio(value: 2, groupValue: 1, onChanged: (v) {}),
          ),
        ),
      ],
    );
  }
}
