import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../../core/theme/app_colors.dart';

class ProductImageSlider extends StatefulWidget {
  final List<String> images;
  final String heroTag;

  const ProductImageSlider({
    super.key,
    required this.images,
    required this.heroTag
  });

  @override
  State<ProductImageSlider> createState() => _ProductImageSliderState();
}

class _ProductImageSliderState extends State<ProductImageSlider> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 250.0,
            viewportFraction: 1.0,
            autoPlay: true,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          items: widget.images.map((imagePath) {
            return Hero(
              tag: imagePath == widget.images[0] ? widget.heroTag : imagePath,
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                height: 250,
              ),
            );
          }).toList(),
        ),

        // ইন্ডিকেটর ডটস
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.images.asMap().entries.map((entry) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: _currentIndex == entry.key ? 18.0 : 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 4.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: _currentIndex == entry.key
                    ? AppColors.primary
                    : AppColors.greyLight,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}