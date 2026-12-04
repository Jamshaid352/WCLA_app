import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/wcla_tour.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../widgets/experience_card.dart';
import 'tour_details_screen.dart';

class ToursScreen extends StatelessWidget {
  const ToursScreen({super.key});

  void _openTour(BuildContext context, WclaTour tour) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => TourDetailsScreen(tour: tour)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tours = AppContentScope.of(context).tours;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('tours.title', fallback: 'Tours of Lahore')),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 13),
            child: Text(
              context.tr(
                'tours.description',
                fallback:
                    'Explore guided heritage walks and cultural experiences from the official WCLA tour listings. Prices and schedules are shown only where published; check the official page for current details.',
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
                final textScale = MediaQuery.textScalerOf(context).scale(1);
                final baseAspectRatio = columns == 1 ? 1.7 : 0.82;
                final aspectRatio =
                    (baseAspectRatio - ((textScale - 1) * .32).clamp(0, .35))
                        .clamp(.65, 1.7)
                        .toDouble();
                return GridView.builder(
                  key: const ValueKey('tours-list'),
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
                  itemCount: tours.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 13,
                    childAspectRatio: aspectRatio,
                  ),
                  itemBuilder: (context, index) {
                    final tour = tours[index];
                    final localizations = AppLocalizations.of(context);
                    return ExperienceCard(
                      key: ValueKey('tour-card-${tour.id}'),
                      title: localizations.content(
                        'tour',
                        tour.id,
                        'title',
                        tour.title,
                      ),
                      description: localizations.content(
                        'tour',
                        tour.id,
                        'description',
                        tour.description,
                      ),
                      imageAsset: tour.imageAsset,
                      onTap: () => _openTour(context, tour),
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
