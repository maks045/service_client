import 'package:flutter/material.dart';

class CircleButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isFocusBorderBlue;

  const CircleButton({
    required this.icon,
    required this.onTap,
    this.isFocusBorderBlue = false,
    super.key,
  });

  @override
  State<CircleButton> createState() => _CircleButtonState();
}

class _CircleButtonState extends State<CircleButton> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (focus) => setState(() => _focused = focus),
      child: GestureDetector(
        onTap: () {
          widget.onTap();
          FocusScope.of(
            context,
          ).requestFocus(FocusNode()); // Trigger focus to get blue border
        },
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: _focused && widget.isFocusBorderBlue
                  ? Colors.blue
                  : Colors.grey.shade300,
              width: 2,
            ),
          ),
          child: Icon(widget.icon, size: 20),
        ),
      ),
    );
  }
}
