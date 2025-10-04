import 'package:flutter/material.dart';

typedef RatingChangeCallback = void Function(double rating);

class StarRating extends StatelessWidget {
  final int starCount;
  final double rating;
  final RatingChangeCallback? onRatingChanged;
  final Color color;
  final double size;
  final String? label; // new optional text

  const StarRating({
    super.key,
    this.starCount = 5,
    this.rating = 0.0,
    this.onRatingChanged,
    this.color = Colors.amber,
    this.size = 24.0,
    this.label,
  });

  Widget _buildStar(BuildContext context, int index) {
    Icon icon;
    if (index >= rating) {
      icon = Icon(Icons.star_border, color: color, size: size);
    } else if (index > rating - 1 && index < rating) {
      icon = Icon(Icons.star_half, color: color, size: size);
    } else {
      icon = Icon(Icons.star, color: color, size: size);
    }

    return InkWell(
      onTap: onRatingChanged == null
          ? null
          : () => onRatingChanged!(index + 1.0),
      child: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> stars = List.generate(
      starCount,
      (index) => _buildStar(context, index),
    );

    if (label != null) {
      stars.add(const SizedBox(width: 6)); // spacing between stars and text
      stars.add(
        Text(
          label!,
          style: TextStyle(fontSize: size * 0.7, fontWeight: FontWeight.bold),
        ),
      );
    }

    return Row(mainAxisSize: MainAxisSize.min, children: stars);
  }
}
