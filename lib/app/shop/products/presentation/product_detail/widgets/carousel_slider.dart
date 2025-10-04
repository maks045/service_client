import 'package:flutter/material.dart';

/// Buyer photo slider widget.
class CarouselSlider extends StatefulWidget {
  const CarouselSlider({
    Key? key,
    required this.sliderHeight,
    this.onTap,
    required List<String> images,
  }) : super(key: key);

  final double sliderHeight;

  final VoidCallback? onTap;

  @override
  _CarouselSliderState createState() => _CarouselSliderState();
}

class _CarouselSliderState extends State<CarouselSlider> {
  late PageController pageController;
  int selectedIndex = 0;

  @override
  void initState() {
    pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(
            height: widget.sliderHeight,
            child: PageView.builder(
              physics: const BouncingScrollPhysics(),
              controller: pageController,
              itemCount: 3,
              onPageChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              itemBuilder: (context, index) {
                // final imageUrl = widget.images.elementAt(index);
                return Image.asset(
                  'assets/images/30-40.jpg',
                  width: double.infinity,
                  height: widget.sliderHeight,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 15,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                  ),
                  margin: const EdgeInsets.all(5),
                  width: 15,
                  height: 10,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:carousel_slider/carousel_slider.dart';
class ProductDetailCarousel extends StatelessWidget {
  const ProductDetailCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      sliderHeight: 300,
      images: [
        'https://example.com/image1.jpg',
        'https://example.com/image2.jpg',
        'https://example.com/image3.jpg',
      ],
      onTap: () {},
    );
  }
}
