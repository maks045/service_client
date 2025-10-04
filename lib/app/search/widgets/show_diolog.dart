import 'package:flutter/material.dart';

class ShowDiolog extends StatelessWidget {
  const ShowDiolog({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            contentPadding: const EdgeInsets.all(16),
            content: SizedBox(
              width: 280,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildOption('По возрастанию цены'),
                  _buildOption('По убыванию цены'),
                  _buildOption('По популярности'),
                  _buildOption('По новинкам'),
                  _buildOption('Ближайшие магазины'),
                  const SizedBox(height: 12),
                  const Text(
                    'Включите геоданные, чтобы мы показали\nближайшие точки продаж',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF7C7C7C),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text('Сортировать по'),
          SizedBox(width: 4),
          Icon(Icons.keyboard_arrow_down_outlined),
        ],
      ),
    );
  }

  Widget _buildOption(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }
}
