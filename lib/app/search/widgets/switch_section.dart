import 'package:flutter/material.dart';

class SwitchSection extends StatelessWidget {
  final bool isSwitched;
  final ValueChanged<bool> onChanged;
  final int count;

  const SwitchSection({
    super.key,
    required this.isSwitched,
    required this.onChanged,
    this.count = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(count, (index) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Высокий рейтинг'),
                Switch(value: isSwitched, onChanged: onChanged),
              ],
            ),
            const SizedBox(height: 20),
          ],
        );
      }),
    );
  }
}
