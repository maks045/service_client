import 'package:flutter/material.dart';

class FilteredColor extends StatelessWidget {
  const FilteredColor({super.key});

  final List<Color> colors = const [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: colors.length,
      separatorBuilder: (context, index) => const SizedBox(width: 8),
      itemBuilder: (context, index) {
        return Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: colors[index],
            shape: BoxShape.circle, // ✅ ensures perfect circle
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
        );
      },
    );
  }
}
