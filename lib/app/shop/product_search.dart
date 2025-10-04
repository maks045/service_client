import 'package:flutter/material.dart';
import 'package:service_client/app/shop/products/presentation/product_detail/product_detail_screen.dart';
import 'package:service_client/core/presentation/buttons/circle_button.dart';

class ProductSearch extends StatefulWidget {
  const ProductSearch({super.key});

  @override
  State<ProductSearch> createState() => _ProductSearchState();
}

class _ProductSearchState extends State<ProductSearch> {
  // Keep a counter per item
  List<int> _counts = List.filled(6, 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.65, // Adjust ratio instead of hard height
        ),
        itemCount: 6,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProductDetailScreen()),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        'assets/images/reika.png',
                        height: 100,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Price + Name
                    const Text(
                      '45 с',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Text('Рейка 30х60 5 шт'),

                    const SizedBox(height: 8),

                    // Shop Row
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 12,
                          backgroundImage: AssetImage(
                            'assets/images/logo2.png',
                          ),
                        ),
                        SizedBox(width: 6),
                        Expanded(child: Text('ИП “Фуркат”')),
                      ],
                    ),

                    const Spacer(),

                    // Counter Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleButton(
                          icon: Icons.remove,
                          onTap: () => setState(() {
                            _counts[index] = (_counts[index] > 0)
                                ? _counts[index] - 1
                                : 0;
                          }),
                        ),
                        Text(
                          '${_counts[index]}',
                          style: const TextStyle(fontSize: 18),
                        ),
                        CircleButton(
                          icon: Icons.add,
                          isFocusBorderBlue: true,
                          onTap: () => setState(() => _counts[index]++),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
