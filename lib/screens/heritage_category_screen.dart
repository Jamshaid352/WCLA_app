import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/heritage_category.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/heritage_image.dart';
import 'heritage_place_details_screen.dart';

class HeritageCategoryScreen extends StatelessWidget {
  const HeritageCategoryScreen({required this.category, super.key});

  final HeritageCategory category;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final categoryTitle = localizations.content(
      'heritageCategory',
      category.id,
      'title',
      category.title,
    );
    final categoryDescription = localizations.content(
      'heritageCategory',
      category.id,
      'description',
      category.description,
    );
    return Scaffold(
      key: ValueKey('heritage-listing-${category.id}'),
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(categoryTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: SizedBox(
              height: 185,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  HeritageImage(
                    imageAsset: category.imageAsset,
                    semanticLabel: category.title,
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xC8241611)],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 17,
                    right: 17,
                    bottom: 15,
                    child: Text(
                      '${category.places.length} ${context.tr('heritage.placesToDiscover', fallback: 'places to discover')}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            categoryDescription,
            style: const TextStyle(
              color: Color(0xFF5D4B40),
              fontSize: 15,
              height: 1.5,
            ),
          ),
          if (category.officialUrl case final officialUrl?) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: ValueKey('open-official-heritage-${category.id}'),
              onPressed: () => _openOfficialPage(context, officialUrl),
              icon: const Icon(Icons.menu_book_outlined),
              label: Text(
                context.tr(
                  'heritage.openOfficial',
                  fallback: 'Learn more',
                ),
              ),
            ),
          ],
          const SizedBox(height: 22),
          Text(
            context.tr(
              'heritage.placesAndStories',
              fallback: 'Places and stories',
            ),
            style: TextStyle(
              color: AppColors.ink,
              fontFamily: 'serif',
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 11),
          for (final place in category.places) ...[
            _HeritagePlaceCard(
              place: place,
              onTap: () => _openPlace(context, place, category),
            ),
            const SizedBox(height: 11),
          ],
        ],
      ),
    );
  }

  Future<void> _openOfficialPage(BuildContext context, String url) async {
    try {
      final opened = await launchInAppBrowser(
        context,
        Uri.parse(url),
        title: context.tr('heritage.openOfficial', fallback: 'Learn more'),
      );
      if (!opened && context.mounted) _showOpenError(context);
    } catch (error) {
      if (context.mounted) _showOpenError(context);
    }
  }

  void _showOpenError(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            'website.error',
            fallback: 'Could not open this page. Try again.',
          ),
        ),
      ),
    );
  }

  void _openPlace(
    BuildContext context,
    HeritagePlace place,
    HeritageCategory category,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder:
            (_) => HeritagePlaceDetailsScreen(
              categoryId: category.id,
              categoryTitle: category.title,
              place: place,
            ),
      ),
    );
  }
}

class _HeritagePlaceCard extends StatelessWidget {
  const _HeritagePlaceCard({required this.place, required this.onTap});

  final HeritagePlace place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(
      context,
    ).content('heritagePlace', place.id, 'title', place.title);
    return Material(
      color: const Color(0xFFFFFCF8),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        key: ValueKey('heritage-place-${place.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFF1E2D2)),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: SizedBox(
                  width: 96,
                  height: 94,
                  child: HeritageImage(
                    imageAsset: place.imageAsset,
                    semanticLabel: place.title,
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      place.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.copper,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontFamily: 'serif',
                        fontSize: 16,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      place.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF756256),
                        fontSize: 11,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.copper,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
