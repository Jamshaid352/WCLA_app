import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/heritage_category.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../widgets/heritage_image.dart';
import 'heritage_category_screen.dart';

class HeritageExploreScreen extends StatelessWidget {
  const HeritageExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = AppContentScope.of(context).heritageCategories;
    return Scaffold(
      key: const ValueKey('heritage-explore-screen'),
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('heritage.title', fallback: 'Heritage Explore')),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: SizedBox(
                height: 245,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const HeritageImage(
                      imageAsset: 'assets/heritage/walled-city.jpg',
                      semanticLabel: 'Aerial view of Walled City of Lahore',
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Color(0xE8241611)],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.tr(
                              'heritage.hero',
                              fallback: 'A city alive with history',
                            ),
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'serif',
                              fontSize: 28,
                              height: 1.1,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            context.tr(
                              'heritage.heroSubtitle',
                              fallback: 'Explore the Walled City of Lahore',
                            ),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: .92),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeading(
                  eyebrow: context.tr(
                    'heritage.introduction',
                    fallback: 'INTRODUCTION',
                  ),
                  title: context.tr(
                    'heritage.introductionTitle',
                    fallback: 'The heart of old Lahore',
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  context.tr(
                    'heritage.introductionBody',
                    fallback:
                        'Within its historic gates, Lahore’s Walled City brings together monumental architecture, busy bazaars, grand havelis and neighbourhood streets. It remains a living place, where heritage and everyday life meet.',
                  ),
                  style: TextStyle(
                    color: Color(0xFF5D4B40),
                    fontSize: 15,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 22),
                const _HistoricalOverviewCard(),
                const SizedBox(height: 26),
                _SectionHeading(
                  eyebrow: context.tr(
                    'heritage.discover',
                    fallback: 'DISCOVER THE CITY',
                  ),
                  title: context.tr(
                    'heritage.byInterest',
                    fallback: 'Explore by interest',
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  context.tr(
                    'heritage.collectionHint',
                    fallback:
                        'Choose a collection to see its landmarks and stories.',
                  ),
                  style: TextStyle(
                    color: Color(0xFF756256),
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 15),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 680 ? 3 : 2;
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: categories.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: .82,
                      ),
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        return _CategoryCard(
                          category: category,
                          onTap: () => _openCategory(context, category),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 18),
                Text(
                  context.tr(
                    'heritage.source',
                    fallback:
                        'Heritage stories curated for exploring the Walled City of Lahore.',
                  ),
                  style: TextStyle(
                    color: Color(0xFF88776B),
                    fontSize: 11,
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

  void _openCategory(BuildContext context, HeritageCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HeritageCategoryScreen(category: category),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

  final HeritageCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(
      context,
    ).content('heritageCategory', category.id, 'title', category.title);
    return Material(
      color: AppColors.brown,
      borderRadius: BorderRadius.circular(19),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: ValueKey('heritage-category-${category.id}'),
        onTap: onTap,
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
                  colors: [Color(0x08000000), Color(0xE8241611)],
                  stops: [.25, 1],
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                width: 31,
                height: 31,
                decoration: const BoxDecoration(
                  color: AppColors.gold,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColors.ink,
                  size: 18,
                ),
              ),
            ),
            Positioned(
              left: 13,
              right: 12,
              bottom: 13,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'serif',
                      fontSize: 18,
                      height: 1.1,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${category.places.length} ${context.tr('heritage.placesToDiscover', fallback: 'places to discover')}',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .9),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoricalOverviewCard extends StatelessWidget {
  const _HistoricalOverviewCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1DE),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF0D7B5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeading(
            eyebrow: context.tr(
              'heritage.overview',
              fallback: 'HISTORICAL OVERVIEW',
            ),
            title: context.tr(
              'heritage.overviewTitle',
              fallback: 'Centuries in every lane',
            ),
          ),
          const SizedBox(height: 10),
          Text(
            context.tr(
              'heritage.overviewBody',
              fallback:
                  'Lahore’s exact age is unknown. Historical accounts place it several centuries before Mahmud of Ghazni’s eleventh-century conquest. Emperor Akbar later fortified the inhabited city with a high brick wall and thirteen gates. Today, the old city is known for its winding streets, architecture and vibrant markets.',
            ),
            style: TextStyle(
              color: Color(0xFF5D4B40),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 9,
            runSpacing: 8,
            children: [
              const _HistoryFact(icon: Icons.location_city, label: '2.6 km²'),
              _HistoryFact(
                icon: Icons.door_front_door_outlined,
                label: '13 ${context.tr('heritage.gates', fallback: 'gates')}',
              ),
              _HistoryFact(
                icon: Icons.auto_awesome,
                label: context.tr(
                  'heritage.livingHeritage',
                  fallback: 'Living heritage',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HistoryFact extends StatelessWidget {
  const _HistoryFact({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .75),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.copper),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.eyebrow, required this.title});

  final String eyebrow;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(
            color: AppColors.copper,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(
            color: AppColors.ink,
            fontFamily: 'serif',
            fontSize: 21,
            height: 1.15,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
