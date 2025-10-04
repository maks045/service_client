import 'package:flutter/material.dart';
import 'package:service_client/app/shop/domain/models/shop_model.dart';
import 'package:service_client/app/shop/widgets/star_rating.dart';

class ShopCard extends StatefulWidget {
  final ShopModel shop;

  const ShopCard({super.key, required this.shop});

  @override
  State<ShopCard> createState() => _ShopCardState();
}

class _ShopCardState extends State<ShopCard> {
  double rating = 3.5;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Image.asset(widget.shop.banner, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(6.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundImage: AssetImage(widget.shop.logo),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.shop.name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            widget.shop.category,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF888888),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      iconSize: 18,
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                Text(
                  widget.shop.address,
                  style: const TextStyle(fontSize: 10),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Открыто: ${widget.shop.time}',
                  style: const TextStyle(fontSize: 10),
                ),
                const SizedBox(height: 4),
                StarRating(
                  rating: rating,
                  onRatingChanged: (newRating) {
                    setState(() {
                      rating = newRating;
                    });
                  },
                  color: Colors.amber,
                  size: 18,
                  label: rating.toString(), // shows "4.5" after stars
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
