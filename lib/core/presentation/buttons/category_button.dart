import 'package:flutter/material.dart';

class CategoryButton extends StatelessWidget {
  final String label;
  final IconData leadingIcon;
  final VoidCallback onPressed;

  const CategoryButton({
    super.key,
    required this.label,
    required this.leadingIcon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Row(
        children: [
          Icon(leadingIcon),
          const SizedBox(width: 4),
          Text(label),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down_rounded),
        ],
      ),
    );
  }
}
