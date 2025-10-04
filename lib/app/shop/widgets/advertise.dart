import 'package:flutter/material.dart';

class Advertise extends StatelessWidget {
  const Advertise({super.key});

  // List of advertisement images
  final List<String> adImages = const [
    'assets/images/advertise1.jpg',
    'assets/images/advertise2.png',
    'assets/images/advertise3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: adImages.length,
      padding: const EdgeInsets.only(left: 0, right: 8),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(right: 16),
          child: _AdCard(imagePath: adImages[index]),
        );
      },
    );
  }
}

// Separate widget for one advertisement card
class _AdCard extends StatelessWidget {
  final String imagePath;

  const _AdCard({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 309,
      height: 105,
      decoration: BoxDecoration(
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            spreadRadius: 3,
            blurRadius: 7,
            offset: Offset(0, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(imagePath, fit: BoxFit.cover),
      ),
    );
  }
}
