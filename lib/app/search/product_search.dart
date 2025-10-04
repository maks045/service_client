import 'package:flutter/material.dart';
import 'package:service_client/app/shop/products/presentation/product_detail/product_detail_screen.dart';
import 'package:service_client/core/presentation/buttons/circle_button.dart';

class ProductSearch extends StatefulWidget {
  const ProductSearch({super.key});

  @override
  State<ProductSearch> createState() => _ProductSearchState();
}

class _ProductSearchState extends State<ProductSearch> {
  int _count = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductDetailScreen()),
          );
        },
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.6,
          ),
          itemCount: 6,
          itemBuilder: (BuildContext context, int index) {
            return Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        child: Image.asset(
                          'assets/images/reika.png',
                          fit: BoxFit.cover, // 👈 makes image fill the box
                          width: double.infinity,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('45 с', style: TextStyle()),
                  Text('Рейка  30х60   5 шт'),
                  Row(
                    children: [
                      CircleAvatar(child: Icon(Icons.home)),
                      Text('ИП “Фуркат”', overflow: TextOverflow.ellipsis),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleButton(
                          icon: Icons.remove,
                          onTap: () => setState(
                            () => _count = (_count > 0) ? _count - 1 : 0,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            '$_count',
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                        CircleButton(
                          icon: Icons.add,
                          isFocusBorderBlue: true,
                          onTap: () => setState(() => _count++),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
