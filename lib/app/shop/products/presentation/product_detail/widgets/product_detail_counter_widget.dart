import 'package:flutter/material.dart';
import 'package:service_client/core/presentation/buttons/circle_button.dart';

class CounterWidget extends StatelessWidget {
  final int count;
  final ValueChanged<int> onChanged;

  const CounterWidget({
    required this.count,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleButton(
            icon: Icons.remove,
            onTap: () => onChanged(count > 0 ? count - 1 : 0),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text('$count', style: const TextStyle(fontSize: 18)),
          ),
          CircleButton(
            icon: Icons.add,
            isFocusBorderBlue: true,
            onTap: () => onChanged(count + 1),
          ),
        ],
      ),
    );
  }
}
