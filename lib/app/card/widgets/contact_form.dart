import 'package:flutter/material.dart';

class ContactForm extends StatelessWidget {
  const ContactForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Адрес и контактные данные',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        TextField(decoration: _inputDecoration('Имя')),
        const SizedBox(height: 12),
        TextField(decoration: _inputDecoration('Телефон')),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(decoration: _inputDecoration('Город, область')),
            ),
            const SizedBox(width: 10),
            Expanded(child: TextField(decoration: _inputDecoration('Улица'))),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(decoration: _inputDecoration('Дом, квартира')),
            ),
          ],
        ),
        const SizedBox(height: 12),
        CheckboxListTile(
          title: const Text(
            'Сохранить эти данные для будущих заказов',
            style: TextStyle(fontSize: 13),
          ),
          value: false,
          onChanged: (v) {},
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  );
}
