import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../models/historical_place.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import 'historical_place_details_screen.dart';

class HeritageMapScreen extends StatefulWidget {
  const HeritageMapScreen({super.key});

  @override
  State<HeritageMapScreen> createState() => _HeritageMapScreenState();
}

class _HeritageMapScreenState extends State<HeritageMapScreen> {
  static const _lahoreCenter = LatLng(31.601, 74.345);

  Timer? _loadingTimer;
  HistoricalPlace? _selectedPlace;
  Object? _tileError;
  bool _isLoading = true;
  bool _hasLoadedTile = false;
  int _mapGeneration = 0;

  @override
  void initState() {
    super.initState();
    _startLoadingTimeout();
  }

  @override
  void dispose() {
    _loadingTimer?.cancel();
    super.dispose();
  }

  void _startLoadingTimeout() {
    _loadingTimer?.cancel();
    _loadingTimer = Timer(const Duration(seconds: 12), () {
      if (mounted && !_hasLoadedTile) {
        setState(() {
          _isLoading = false;
          _tileError ??= StateError('Map tiles timed out.');
        });
      }
    });
  }

  void _markTileLoaded() {
    if (_hasLoadedTile) return;
    _hasLoadedTile = true;
    _loadingTimer?.cancel();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _tileError = null;
        });
      }
    });
  }

  void _onTileError(Object error) {
    _tileError = error;
  }

  void _retryTiles() {
    setState(() {
      _mapGeneration++;
      _isLoading = true;
      _hasLoadedTile = false;
      _tileError = null;
    });
    _startLoadingTimeout();
  }

  Future<void> _openDirections(HistoricalPlace place) async {
    final uri = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': '${place.latitude},${place.longitude}',
    });
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        _showMessage(
          context.tr(
            'map.directionsError',
            fallback: 'Could not open directions.',
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        _showMessage(
          context.tr(
            'map.directionsError',
            fallback: 'Could not open directions.',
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

  void _openPlace(HistoricalPlace place) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HistoricalPlaceDetailsScreen(place: place),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final places = AppContentScope.of(context).places;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('map.title', fallback: 'Heritage Map')),
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  key: ValueKey('heritage-map-$_mapGeneration'),
                  options: MapOptions(
                    initialCenter: _lahoreCenter,
                    initialZoom: 11.8,
                    minZoom: 11,
                    maxZoom: 18,
                    onTap: (_, __) => setState(() => _selectedPlace = null),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.wcla',
                      errorTileCallback: (tile, error, stackTrace) {
                        _onTileError(error);
                      },
                      tileBuilder:
                          (context, tileWidget, tile) => AnimatedBuilder(
                            animation: tile,
                            builder: (context, child) {
                              if (tile.readyToDisplay && !tile.loadError) {
                                _markTileLoaded();
                              }
                              return child!;
                            },
                            child: tileWidget,
                          ),
                    ),
                    MarkerLayer(
                      markers:
                          places.map((place) {
                            final selected = place.id == _selectedPlace?.id;
                            return Marker(
                              point: LatLng(place.latitude, place.longitude),
                              width: selected ? 56 : 46,
                              height: selected ? 62 : 56,
                              child: GestureDetector(
                                key: ValueKey('map-marker-${place.id}'),
                                onTap:
                                    () =>
                                        setState(() => _selectedPlace = place),
                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(7),
                                      decoration: BoxDecoration(
                                        color:
                                            selected
                                                ? AppColors.gold
                                                : AppColors.brown,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black26,
                                            blurRadius: 5,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        Icons.account_balance_rounded,
                                        size: selected ? 22 : 19,
                                        color:
                                            selected
                                                ? AppColors.brown
                                                : Colors.white,
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_drop_down,
                                      size: 17,
                                      color:
                                          selected
                                              ? AppColors.brown
                                              : AppColors.brown,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                    ),
                    RichAttributionWidget(
                      attributions: [
                        TextSourceAttribution('© OpenStreetMap contributors'),
                      ],
                    ),
                  ],
                ),
                if (_isLoading)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: ColoredBox(
                        color: Colors.white.withValues(alpha: .5),
                        child: Center(
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 17,
                                vertical: 12,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(
                                    width: 19,
                                    height: 19,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  const SizedBox(width: 11),
                                  Text(
                                    context.tr(
                                      'map.loading',
                                      fallback: 'Loading map…',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                if (!_isLoading && _tileError != null)
                  Positioned(
                    top: 10,
                    left: 12,
                    right: 12,
                    child: Material(
                      color: const Color(0xFFFFF1DE),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.wifi_off_rounded,
                              color: AppColors.copper,
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Text(
                                context.tr(
                                  'map.error',
                                  fallback:
                                      'Map tiles could not load. Check your connection.',
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: _retryTiles,
                              child: Text(
                                context.tr('map.retry', fallback: 'Retry'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (_selectedPlace case final selected?) ...[
            _SelectedPlaceCard(
              place: selected,
              onDirections: () => _openDirections(selected),
              onDetails: () => _openPlace(selected),
            ),
          ] else
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 11, 16, 14),
              child: Text(
                context.tr(
                  'map.select',
                  fallback: 'Select a marker to see place details.',
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF756256)),
              ),
            ),
        ],
      ),
    );
  }
}

class _SelectedPlaceCard extends StatelessWidget {
  const _SelectedPlaceCard({
    required this.place,
    required this.onDirections,
    required this.onDetails,
  });

  final HistoricalPlace place;
  final VoidCallback onDirections;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(
      context,
    ).content('place', place.id, 'title', place.title);
    return Card(
      margin: const EdgeInsets.fromLTRB(13, 9, 13, 12),
      color: const Color(0xFFFFFCF8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: const BorderSide(color: Color(0xFFEEDFCF)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 11, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              place.address,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Color(0xFF756256), fontSize: 12),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onDetails,
                    icon: const Icon(Icons.info_outline, size: 18),
                    label: Text(
                      context.tr(
                        'common.viewDetails',
                        fallback: 'View details',
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onDirections,
                    icon: const Icon(Icons.directions_outlined, size: 18),
                    label: Text(
                      context.tr(
                        'map.openDirections',
                        fallback: 'Open directions',
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.brown,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
