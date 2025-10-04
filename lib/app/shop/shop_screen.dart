import 'package:flutter/material.dart';
import 'package:service_client/app/shop/domain/models/shop_model.dart';
import 'package:service_client/app/shop/widgets/advertise.dart';
import 'package:service_client/app/shop/widgets/shop_card.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  double rating = 3.5;

  final List<ShopModel> shops = List.generate(
    10,
    (index) => ShopModel(
      name: "АПСАТАР АТА $index",
      category: "Металлоизделия",
      address: "ул. Мамырова, 252/4 (ор.: ДЭУ)",
      time: "09:00 - 22:00",
      banner: "assets/images/banner.jpg",
      logo: "assets/images/logo2.png",
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 54,
          elevation: 0,
          backgroundColor: Colors.white,
          flexibleSpace: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.cover, // make sure it scales fully
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 19),
              const SizedBox(height: 120, child: Advertise()),
              const SizedBox(height: 20),
              const Text(
                'Магазины',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  itemCount: shops.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8.0,
                    crossAxisSpacing: 8.0,
                    childAspectRatio: 0.8, // ✅ keep consistent card sizing
                  ),
                  itemBuilder: (context, index) {
                    final shop = shops[index];
                    return ShopCard(shop: shop);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
