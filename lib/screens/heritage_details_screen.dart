import 'package:flutter/material.dart';

import '../models/heritage_slide.dart';
import '../theme/app_colors.dart';
import '../widgets/wcla_asset_image.dart';

class HeritageDetailsScreen extends StatelessWidget {
  const HeritageDetailsScreen({required this.slide, super.key});

  final HeritageSlide slide;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('heritage-details-screen'),
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: const Text('Heritage'),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          AspectRatio(
            aspectRatio: 1.45,
            child: WclaAssetImage(
              slide.image,
              fit: BoxFit.cover,
              semanticLabel: slide.title,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slide.location.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.copper,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  slide.title,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontFamily: 'serif',
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  slide.description,
                  style: const TextStyle(
                    color: AppColors.ink,
                    height: 1.5,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
