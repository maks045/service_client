import 'package:flutter/material.dart';
import 'package:service_client/app/card/cart_model.dart';
import 'package:service_client/app/card/order_checkout.dart';
import 'package:service_client/app/card/widgets/cart_header.dart';
import 'package:service_client/app/card/widgets/cart_summary.dart';
import 'package:service_client/app/user/user_screen.dart';
import 'package:service_client/core/presentation/buttons/circle_button.dart';
import 'package:service_client/core/presentation/theme/app_theme.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
        title: const Text(
          'Корзина',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 12),
          Icon(Icons.ios_share, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const CartHeader(),
            const Divider(),
            CartItem(
              image: 'assets/images/img5.jpg',
              shopName: 'АПСАТАР АТА',
              price: '1 245 с',
              title: 'Рейка деревянная',
              subtitle: '4 м, 20x25 мм, сосна, Россия',
              count: _count,
              onCountChanged: (newCount) => setState(() => _count = newCount),
            ),
            CartItem(
              image: 'assets/images/img6.png',
              shopName: 'АПСАТАР АТА',
              price: '1 245 с',
              title: 'Рейка деревянная',
              subtitle: '4 м, 20x25 мм, сосна, Россия',
              count: _count,
              onCountChanged: (newCount) => setState(() => _count = newCount),
            ),
            const SizedBox(height: 20),
            const CartSummary(),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const OrderCheckoutScreen()),
              );
            },
            child: const Text(
              'Перейти к оформлению заказа',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
