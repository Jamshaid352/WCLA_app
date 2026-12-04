import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/gallery_category.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../widgets/experience_card.dart';
import 'gallery_category_screen.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  void _openCategory(BuildContext context, GalleryCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GalleryCategoryScreen(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = AppContentScope.of(context).galleries;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('gallery.title', fallback: 'WCLA Gallery')),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 13),
            child: Text(
              context.tr(
                'gallery.description',
                fallback:
                    'Browse photographs from WCLA’s official collections. Tap a collection to open its image grid.',
              ),
              style: const TextStyle(
                color: Color(0xFF66544A),
                fontSize: 14,
                height: 1.45,
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final columns =
                    constraints.maxWidth >= 900
                        ? 3
                        : constraints.maxWidth >= 520
                        ? 2
                        : 1;
                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
                  itemCount: categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 13,
                    childAspectRatio: columns == 1 ? 1.7 : 0.82,
                  ),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return ExperienceCard(
                      key: ValueKey('gallery-category-${category.id}'),
                      title: category.title,
                      description: category.description,
                      imageAsset: category.coverAsset,
                      onTap: () => _openCategory(context, category),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
