import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/historical_place.dart';
import '../state/app_content_store.dart';
import '../state/app_preferences.dart';
import '../theme/app_colors.dart';
import '../widgets/destination_card.dart';
import 'historical_place_details_screen.dart';

class SavedPlacesScreen extends StatelessWidget {
  const SavedPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final preferences = AppPreferencesScope.of(context);
    final allPlaces = AppContentScope.of(context).places;
    final places =
        allPlaces
            .where((place) => preferences.favoriteIds.contains(place.id))
            .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('favorites.title', fallback: 'Saved Places')),
      ),
      body:
          !preferences.isLoaded
              ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 12),
                    Text(context.tr('common.loading', fallback: 'Loading…')),
                  ],
                ),
              )
              : preferences.storageError != null
              ? _StorageError(onRetry: preferences.reload)
              : places.isEmpty
              ? _EmptySavedPlaces()
              : GridView.builder(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                itemCount: places.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:
                      MediaQuery.sizeOf(context).width < 380 ? 1 : 2,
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
                    isFavorite: true,
                    onFavorite: () => _removeFavorite(context, place),
                    onTap: () => _openPlace(context, place),
                  );
                },
              ),
    );
  }

  Future<void> _removeFavorite(
    BuildContext context,
    HistoricalPlace place,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            icon: const Icon(Icons.favorite_border_rounded),
            title: Text(
              context.tr(
                'favorites.removeTitle',
                fallback: 'Remove saved place?',
              ),
            ),
            content: Text(
              context.tr(
                'favorites.removeBody',
                fallback: 'This place will be removed from your saved list.',
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(context.tr('common.cancel', fallback: 'Cancel')),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(
                  context.tr(
                    'common.removeSaved',
                    fallback: 'Remove from saved places',
                  ),
                ),
              ),
            ],
          ),
    );
    if (!context.mounted || confirmed != true) return;

    try {
      await AppPreferencesScope.of(context).toggleFavorite(place.id);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'favorites.saveError',
                fallback: 'Could not update saved places. Try again.',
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

class _StorageError extends StatelessWidget {
  const _StorageError({required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 42, color: AppColors.copper),
            const SizedBox(height: 12),
            Text(
              context.tr(
                'favorites.loadError',
                fallback: 'Could not load saved places. Try again.',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            FilledButton(
              onPressed: onRetry,
              child: Text(context.tr('common.retry', fallback: 'Retry')),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptySavedPlaces extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.favorite_border_rounded,
              color: AppColors.copper,
              size: 48,
            ),
            const SizedBox(height: 12),
            Text(
              context.tr(
                'favorites.empty.title',
                fallback: 'No saved places yet',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              context.tr(
                'favorites.empty.body',
                fallback: 'Tap the heart on a place to save it here.',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF756256)),
            ),
          ],
        ),
      ),
    );
  }
}
