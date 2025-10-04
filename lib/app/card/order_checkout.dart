import 'package:flutter/material.dart';
import 'package:service_client/app/card/card_screen.dart';
import 'package:service_client/app/card/widgets/confirm_button.dart';
import 'package:service_client/app/card/widgets/contact_form.dart';
import 'package:service_client/app/card/widgets/delivery_methods.dart';
import 'package:service_client/app/card/widgets/payment_methods.dart';
import 'package:service_client/app/card/widgets/product_item.dart';
import 'package:service_client/app/card/widgets/shop_header.dart';
import 'package:service_client/app/card/widgets/summary_section.dart';
import 'package:service_client/app/user/user_screen.dart';

class OrderCheckoutScreen extends StatefulWidget {
  const OrderCheckoutScreen({super.key});

  @override
  State<OrderCheckoutScreen> createState() => _OrderCheckoutScreenState();
}

class _OrderCheckoutScreenState extends State<OrderCheckoutScreen> {
  int _count = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CardScreen()),
            );
          },
          icon: const Icon(Icons.arrow_back_ios),
        ),
        title: const Text(
          'Оформление заказа',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ShopHeader(),
            ProductItem(
              count: _count,
              onIncrease: () => setState(() => _count++),
              onDecrease: () =>
                  setState(() => _count = (_count > 1) ? _count - 1 : 1),
            ),
            const SizedBox(height: 20),
            const DeliveryMethods(),
            const SizedBox(height: 20),
            const SummarySection(),
            const SizedBox(height: 24),
            const ContactForm(),
            const SizedBox(height: 24),
            const PaymentMethods(),
          ],
        ),
      ),
      floatingActionButton: ConfirmButton(
        totalPrice: _count * 1245,
        onConfirm: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const UserScreen()),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
