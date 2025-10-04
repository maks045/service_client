import 'package:flutter/material.dart';
import 'package:service_client/app/search/category/category_screen.dart';
import 'package:service_client/app/search/filter/product_filter.dart';
import 'package:service_client/app/search/widgets/grid_section.dart';
import 'package:service_client/app/search/widgets/search_grid_item.dart';
import 'package:service_client/app/search/widgets/show_diolog.dart';
import 'package:service_client/app/shop/product_search.dart';
import 'package:service_client/core/presentation/buttons/category_button.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // Search field
              TextField(
                decoration: InputDecoration(
                  hintText: 'Поиск',
                  suffixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Buttons row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CategoryButton(
                      label: 'Категории',
                      leadingIcon: Icons.format_list_bulleted_sharp,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategoryScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    ShowDiolog(),
                    const SizedBox(width: 8),
                    CategoryButton(
                      label: 'Фильтр',
                      leadingIcon: Icons.category_rounded,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductFilter(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Grid sections
              GridSection(),
            ],
          ),
        ),
      ),
    );
  }
}
