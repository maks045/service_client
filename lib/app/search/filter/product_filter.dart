import 'package:flutter/material.dart';
import 'package:service_client/app/search/widgets/color_filter.dart';
import 'package:service_client/app/search/widgets/brands_section.dart';
import 'package:service_client/app/search/widgets/switch_section.dart';
import 'package:service_client/core/presentation/theme/app_theme.dart';

class ProductFilter extends StatefulWidget {
  const ProductFilter({super.key});

  @override
  State<ProductFilter> createState() => _ProductFilterState();
}

class _ProductFilterState extends State<ProductFilter> {
  double _volume = 0.5;
  bool _isSwitched = false;

  final List<String> brands = [
    "Stella",
    "Cosca Decor",
    "Grace",
    "LAKO DECOR",
    "Леспрофф",
    "Cosca",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Фильтры'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Закрыть',
              style: TextStyle(color: AppTheme.primaryColor),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Color section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Цвет',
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
            SizedBox(height: 100, child: const FilteredColor()),
            const SizedBox(height: 20),

            // Switch sections
            SwitchSection(
              isSwitched: _isSwitched,
              onChanged: (val) => setState(() => _isSwitched = val),
              count: 2,
            ),

            // Shop section
            BrandsSection(brands: brands),

            // Additional Switch sections
            SwitchSection(
              isSwitched: _isSwitched,
              onChanged: (val) => setState(() => _isSwitched = val),
              count: 3,
            ),

            // Price section
            const Text(
              'Цена',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Slider(
              value: _volume,
              min: 0,
              max: 1,
              divisions: 10,
              label: "${(_volume * 100).round()}%",
              onChanged: (val) => setState(() => _volume = val),
            ),
            const SizedBox(height: 20),

            // Brands buttons
            BrandsSection(brands: brands),

            const SizedBox(height: 20),

            // Close button
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blueAccent,
              ),
              child: const Text(
                'Закрыть',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
