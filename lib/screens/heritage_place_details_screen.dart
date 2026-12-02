import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/heritage_category.dart';
import '../theme/app_colors.dart';
import '../widgets/heritage_image.dart';

class HeritagePlaceDetailsScreen extends StatelessWidget {
  const HeritagePlaceDetailsScreen({
    required this.categoryId,
    required this.categoryTitle,
    required this.place,
    super.key,
  });

  final String categoryId;
  final String categoryTitle;
  final HeritagePlace place;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final categoryTitle = localizations.content(
      'heritageCategory',
      categoryId,
      'title',
      this.categoryTitle,
    );
    final title = localizations.content(
      'heritagePlace',
      place.id,
      'title',
      place.title,
    );
    return Scaffold(
      key: ValueKey('heritage-place-details-${place.id}'),
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(categoryTitle),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          AspectRatio(
            aspectRatio: 1.35,
            child: HeritageImage(
              imageAsset: place.imageAsset,
              semanticLabel: place.title,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(21, 21, 21, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  categoryTitle.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.copper,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontFamily: 'serif',
                    fontSize: 29,
                    height: 1.1,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  place.subtitle,
                  style: const TextStyle(
                    color: AppColors.copper,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  place.description,
                  style: const TextStyle(
                    color: Color(0xFF5D4B40),
                    fontSize: 16,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(color: Color(0xFFE7D8C8)),
                const SizedBox(height: 7),
                const Text(
                  'Heritage story curated for exploring the Walled City of Lahore.',
                  style: TextStyle(
                    color: Color(0xFF88776B),
                    fontSize: 12,
                    height: 1.4,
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
