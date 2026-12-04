import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/historical_place.dart';
import '../state/app_content_store.dart';
import '../state/app_preferences.dart';
import '../theme/app_colors.dart';
import '../widgets/destination_card.dart';
import 'historical_place_details_screen.dart';

class HistoricalPlacesScreen extends StatelessWidget {
  const HistoricalPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final preferences = AppPreferencesScope.of(context);
    final places = AppContentScope.of(context).places;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(
          context.tr('places.title', fallback: 'What to See in Lahore'),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        itemCount: places.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: MediaQuery.sizeOf(context).width < 380 ? 1 : 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio:
              1.08 -
              ((MediaQuery.textScalerOf(context).scale(1) - 1) * .18)
                  .clamp(0, .25)
                  .toDouble(),
        ),
        itemBuilder: (context, index) {
          final place = places[index];
          return DestinationCard(
            destination: place,
            isFavorite: preferences.isFavorite(place.id),
            onFavorite: () => _toggleFavorite(context, place),
            onTap: () => _openPlace(context, place),
          );
        },
      ),
    );
  }

  Future<void> _toggleFavorite(
    BuildContext context,
    HistoricalPlace place,
  ) async {
    try {
      await AppPreferencesScope.of(context).toggleFavorite(place.id);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'favorites.saveError',
                fallback: 'Could not save this place. Try again.',
              ),
            ),
          ),
        );
      }
    }
  }

  void _openPlace(BuildContext context, HistoricalPlace place) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HistoricalPlaceDetailsScreen(place: place),
      ),
    );
  }
}
