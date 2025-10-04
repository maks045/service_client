import 'package:flutter/material.dart';

class BrandsSection extends StatelessWidget {
  final List<String> brands;

  const BrandsSection({super.key, required this.brands});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Магазины',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_forward_ios, size: 16),
              label: const Text('Все'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: brands
              .map(
                (brand) => OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ), // less radius as requested
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/img4.jpg',
                        width: 24,
                        height: 24,
                      ), // add img for each brand
                      const SizedBox(width: 4),
                      Text(brand),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
