import 'package:flutter/material.dart';

class ShopHeader extends StatelessWidget {
  const ShopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        CircleAvatar(
          radius: 18,
          backgroundImage: AssetImage('assets/images/logo2.png'),
        ),
        SizedBox(width: 8),
        Text('АПСАТАР АТА', style: TextStyle(fontWeight: FontWeight.w600)),
        Spacer(),
        Text(
          'Общая сумма: 3453 c',
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ],
    );
  }
}
