import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../models/historical_place.dart';
import '../state/app_preferences.dart';
import '../theme/app_colors.dart';
import '../widgets/wcla_asset_image.dart';

class HistoricalPlaceDetailsScreen extends StatefulWidget {
  const HistoricalPlaceDetailsScreen({required this.place, super.key});

  final HistoricalPlace place;

  @override
  State<HistoricalPlaceDetailsScreen> createState() =>
      _HistoricalPlaceDetailsScreenState();
}

class _HistoricalPlaceDetailsScreenState
    extends State<HistoricalPlaceDetailsScreen> {
  late final PageController _pageController;
  int _activeImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _toggleFavorite() async {
    try {
      await AppPreferencesScope.of(context).toggleFavorite(widget.place.id);
    } catch (error) {
      if (mounted) {
        _showMessage(
          context.tr(
            'favorites.saveError',
            fallback: 'Could not save this place. Try again.',
          ),
        );
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openDirections() async {
    final uri = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': '${widget.place.latitude},${widget.place.longitude}',
    });
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        _showMessage(
          context.tr(
            'map.directionsError',
            fallback: 'Could not open map directions.',
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        _showMessage(
          context.tr(
            'map.directionsError',
            fallback: 'Could not open map directions.',
          ),
        );
      }
    }
  }

  Future<void> _sharePlace() async {
    final localizations = AppLocalizations.of(context);
    final title = localizations.content(
      'place',
      widget.place.id,
      'title',
      widget.place.title,
    );
    final introduction = localizations.content(
      'place',
      widget.place.id,
      'introduction',
      widget.place.introduction,
    );
    try {
      await Share.share(
        '$title\n'
        '$introduction\n\n'
        '${context.tr('places.location', fallback: 'Location')}: '
        '${widget.place.address}\n'
        '${context.tr('common.moreInfo', fallback: 'More information')}: '
        '${widget.place.sourceUrl}',
        subject: title,
      );
    } catch (error) {
      if (mounted) {
        _showMessage(
          context.tr('share.error', fallback: 'Could not share this place.'),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    final preferences = AppPreferencesScope.of(context);
    final localizations = AppLocalizations.of(context);
    final title = localizations.content(
      'place',
      place.id,
      'title',
      place.title,
    );
    final subtitle = localizations.content(
      'place',
      place.id,
      'subtitle',
      place.subtitle,
    );
    final introduction = localizations.content(
      'place',
      place.id,
      'introduction',
      place.introduction,
    );
    final description = localizations.content(
      'place',
      place.id,
      'description',
      place.description,
    );
    final location = localizations.content(
      'place',
      place.id,
      'location',
      place.location,
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('places.details', fallback: 'Heritage place')),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            tooltip:
                preferences.isFavorite(place.id)
                    ? context.tr(
                      'common.removeSaved',
                      fallback: 'Remove from saved places',
                    )
                    : context.tr('common.savePlace', fallback: 'Save place'),
            icon: Icon(
              preferences.isFavorite(place.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color:
                  preferences.isFavorite(place.id)
                      ? const Color(0xFFC94848)
                      : AppColors.brown,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final galleryHeight = (constraints.maxWidth / 1.45).clamp(
                280.0,
                430.0,
              );
              return SizedBox(
                height: galleryHeight,
                child: Stack(
                  children: [
                    PageView.builder(
                      key: ValueKey('place-gallery-${place.id}'),
                      controller: _pageController,
                      itemCount: place.displayImages.length,
                      onPageChanged:
                          (index) => setState(() => _activeImageIndex = index),
                      itemBuilder:
                          (context, index) => WclaAssetImage(
                            place.displayImages[index],
                            fit: BoxFit.cover,
                            semanticLabel: place.title,
                            width: double.infinity,
                          ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(18, 30, 18, 13),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Color(0xBB000000)],
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (
                              var index = 0;
                              index < place.displayImages.length;
                              index++
                            )
                              AnimatedContainer(
                                key: ValueKey('place-gallery-dot-$index'),
                                duration: const Duration(milliseconds: 180),
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                ),
                                width: _activeImageIndex == index ? 18 : 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color:
                                      _activeImageIndex == index
                                          ? AppColors.gold
                                          : Colors.white70,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(21, 21, 21, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  location.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.copper,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.ink,
                    fontFamily: 'serif',
                    fontSize: 29,
                    height: 1.1,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.copper,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  introduction,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 16,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF5D4B40),
                    fontSize: 15,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 23),
                _InformationCard(
                  icon: Icons.location_on_outlined,
                  title: context.tr(
                    'places.location',
                    fallback: 'Location & address',
                  ),
                  text: place.address,
                ),
                if (place.visitingInfo case final visitingInfo?) ...[
                  const SizedBox(height: 11),
                  _InformationCard(
                    icon: Icons.access_time,
                    title: context.tr(
                      'places.visiting',
                      fallback: 'Visiting information',
                    ),
                    text: visitingInfo,
                  ),
                ],
                const SizedBox(height: 16),
                Wrap(
                  spacing: 9,
                  runSpacing: 9,
                  children: [
                    FilledButton.icon(
                      onPressed: _openDirections,
                      icon: const Icon(Icons.directions_outlined),
                      label: Text(
                        context.tr('common.directions', fallback: 'Directions'),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.brown,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _sharePlace,
                      icon: const Icon(Icons.share_outlined),
                      label: Text(
                        context.tr('common.share', fallback: 'Share'),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _toggleFavorite,
                      icon: Icon(
                        preferences.isFavorite(place.id)
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                      label: Text(
                        preferences.isFavorite(place.id)
                            ? context.tr('common.saved', fallback: 'Saved')
                            : context.tr(
                              'common.savePlace',
                              fallback: 'Save place',
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 19),
                const Divider(color: Color(0xFFE7D8C8)),
                const SizedBox(height: 7),
                Text(
                  '${context.tr('places.source', fallback: 'Heritage information and photographs: Punjab Walled Cities & Heritage Areas Authority.')} ${place.sourceUrl}',
                  style: const TextStyle(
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

class _InformationCard extends StatelessWidget {
  const _InformationCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF8),
        border: Border.all(color: const Color(0xFFEEDFCF)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.copper),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text,
                  style: const TextStyle(color: Color(0xFF5D4B40), height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
