import 'package:flutter/material.dart';
import 'package:service_client/app/card/card_screen.dart';
import 'package:service_client/app/shop/products/presentation/product_detail/widgets/carousel_slider.dart';
import 'widgets/product_detail_appbar.dart';
import 'widgets/product_detail_title_fav.dart';
import 'widgets/product_detail_counter_price.dart';
import 'widgets/product_detail_choice_section.dart';
import 'widgets/product_detail_filter_section.dart';
import 'widgets/product_detail_description.dart';
import 'widgets/product_detail_product_list.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int mainCount = 1;

  String selectedLength = "6";
  String selectedWood = "сосна";
  String selectedHeight = "20";
  List<String> selectedManufacturers = [];

  final lengths = ["6", "4"];
  final heights = ["20", "25", "30", "35", "40", "45", "50"];
  final woods = ["сосна", "береза", "тополь", "дуб"];
  final manufacturers = ["Россия", "Китай", "Ак Кайын Строй"];

  List<int> recommendedCounts = List.filled(10, 1);
  List<int> toolsCounts = List.filled(10, 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ProductDetailAppBar(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ProductDetailCarousel(),
                const SizedBox(height: 16),
                const ProductDetailTitleFav(),
                const SizedBox(height: 16),
                ProductDetailCounterPrice(
                  count: mainCount,
                  onChanged: (val) => setState(() => mainCount = val),
                ),
                const SizedBox(height: 16),
                ProductDetailChoiceSection(
                  title: "Длина (м)",
                  options: ["6", "4"],
                  selected: selectedLength,
                  onSelect: (val) => setState(() => selectedLength = val),
                ),
                ProductDetailChoiceSection(
                  title: "Высота (мм)",
                  options: heights,
                  selected: selectedHeight,
                  onSelect: (val) => setState(() => selectedHeight = val),
                ),
                ProductDetailChoiceSection(
                  title: "Тип дерева",
                  options: woods,
                  selected: selectedWood,
                  onSelect: (val) => setState(() => selectedWood = val),
                ),
                ProductDetailFilterSection(
                  manufacturers: manufacturers,
                  selected: selectedManufacturers,
                  onChanged: (newList) =>
                      setState(() => selectedManufacturers = newList),
                ),
                const SizedBox(height: 16),
                const ProductDetailDescription(),
                const SizedBox(height: 16),
                ProductDetailProductList(
                  title: "Продавец рекомендует",
                  counts: recommendedCounts,
                  onChanged: (index, val) =>
                      setState(() => recommendedCounts[index] = val),
                ),
                const SizedBox(height: 16),
                ProductDetailProductList(
                  title: "Инструменты",
                  counts: toolsCounts,
                  onChanged: (index, val) =>
                      setState(() => toolsCounts[index] = val),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CardScreen()),
          );
        },
        icon: const Icon(Icons.shopping_cart),
        backgroundColor: Colors.yellowAccent,
        label: const Text('2500 с'),
      ),
    );
  }
}
