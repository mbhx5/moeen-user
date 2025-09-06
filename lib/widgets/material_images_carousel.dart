
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:moeen_user/utils/extensions.dart';
import '../../models/trip_detail_model.dart';
import '../utils/api_url.dart';

class MaterialImagesCarousel extends StatefulWidget {
  final List<MaterialImages> materialImages;

  const MaterialImagesCarousel({super.key, required this.materialImages});

  @override
  State<MaterialImagesCarousel> createState() => _MaterialImagesCarouselState();
}

class _MaterialImagesCarouselState extends State<MaterialImagesCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.materialImages.isEmpty) {
      return const Center(child: Text("No images available"));
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            viewportFraction: 1.0,
            enableInfiniteScroll: false,
            height: 18.h,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          items: widget.materialImages.map((image) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                "${ApiUrls.image_base_url}${image.url}",
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Text("Image load failed"));
                },
              ),
            );
          }).toList(),
        ),

        // Left arrow
        if (_currentIndex > 0)
          Positioned(
            left: 8,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex--;
                });
              },
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.5),
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
          ),

        // Right arrow
        if (_currentIndex < widget.materialImages.length - 1)
          Positioned(
            right: 8,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex++;
                });
              },
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.5),
                child: const Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ),
          ),
      ],
    );
  }
}
