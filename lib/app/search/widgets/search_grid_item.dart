import 'package:flutter/material.dart';

class SearchGridItem extends StatelessWidget {
  final String label;
  final String imagePath;
  final Color backgroundColor;

  const SearchGridItem({
    super.key,
    required this.label,
    required this.imagePath,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            spreadRadius: 3,
            blurRadius: 7,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w400)),
          Expanded(child: Image.asset(imagePath, fit: BoxFit.cover)),
        ],
      ),
    );
  }
}
