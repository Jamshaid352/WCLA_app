import 'package:flutter/material.dart';

import '../data/historical_places.dart';
import '../data/wcla_events.dart';
import '../data/wcla_tours.dart';
import '../l10n/app_localizations.dart';
import '../models/historical_place.dart';
import '../models/wcla_event.dart';
import '../models/wcla_tour.dart';
import '../theme/app_colors.dart';
import '../widgets/wcla_asset_image.dart';
import 'event_details_screen.dart';
import 'historical_place_details_screen.dart';
import 'tour_details_screen.dart';

enum _SearchKind { place, tour, event }

class _SearchResult {
  const _SearchResult({
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.image,
    this.place,
    this.tour,
    this.event,
  });

  final _SearchKind kind;
  final String title;
  final String subtitle;
  final String image;
  final HistoricalPlace? place;
  final WclaTour? tour;
  final WclaEvent? event;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  _SearchKind? _selectedKind;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchResult> _results(AppLocalizations localizations) {
    final query = _controller.text.trim().toLowerCase();
    if (query.isEmpty) return const [];

    final results = <_SearchResult>[];
    for (final place in historicalPlaces) {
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
      final searchable = [
        title,
        place.title,
        subtitle,
        place.subtitle,
        place.introduction,
        place.description,
        place.location,
      ];
      if (_matches(searchable, query) &&
          (_selectedKind == null || _selectedKind == _SearchKind.place)) {
        results.add(
          _SearchResult(
            kind: _SearchKind.place,
            title: title,
            subtitle: subtitle,
            image: place.images.first,
            place: place,
          ),
        );
      }
    }

    for (final tour in wclaTours) {
      final title = localizations.content('tour', tour.id, 'title', tour.title);
      final searchable = [
        title,
        tour.title,
        tour.description,
        ...tour.highlights,
      ];
      if (_matches(searchable, query) &&
          (_selectedKind == null || _selectedKind == _SearchKind.tour)) {
        results.add(
          _SearchResult(
            kind: _SearchKind.tour,
            title: title,
            subtitle: localizations.text('search.tours', fallback: 'Tour'),
            image: tour.imageAsset,
            tour: tour,
          ),
        );
      }
    }

    for (final event in wclaEvents) {
      final title = localizations.content(
        'event',
        event.id,
        'title',
        event.title,
      );
      final searchable = [
        title,
        event.title,
        event.description,
        if (event.venue != null) event.venue!,
      ];
      if (_matches(searchable, query) &&
          (_selectedKind == null || _selectedKind == _SearchKind.event)) {
        results.add(
          _SearchResult(
            kind: _SearchKind.event,
            title: title,
            subtitle: localizations.text('search.events', fallback: 'Event'),
            image: event.imageAsset,
            event: event,
          ),
        );
      }
    }
    return results;
  }

  bool _matches(List<String> values, String query) =>
      values.any((value) => value.toLowerCase().contains(query));

  void _openResult(_SearchResult result) {
    final screen = switch (result.kind) {
      _SearchKind.place => HistoricalPlaceDetailsScreen(place: result.place!),
      _SearchKind.tour => TourDetailsScreen(tour: result.tour!),
      _SearchKind.event => EventDetailsScreen(event: result.event!),
    };
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final results = _results(localizations);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('search.title', fallback: 'Search')),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(17, 8, 17, 10),
            child: TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: context.tr(
                  'search.hint',
                  fallback: 'Search places, tours or events',
                ),
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon:
                    _controller.text.isEmpty
                        ? null
                        : IconButton(
                          tooltip:
                              MaterialLocalizations.of(
                                context,
                              ).deleteButtonTooltip,
                          onPressed: () {
                            _controller.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                _filterChip(context.tr('search.all', fallback: 'All'), null),
                _filterChip(
                  context.tr('search.places', fallback: 'Places'),
                  _SearchKind.place,
                ),
                _filterChip(
                  context.tr('search.tours', fallback: 'Tours'),
                  _SearchKind.tour,
                ),
                _filterChip(
                  context.tr('search.events', fallback: 'Events'),
                  _SearchKind.event,
                ),
              ],
            ),
          ),
          const SizedBox(height: 7),
          if (_controller.text.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 2, 18, 5),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  results.isEmpty
                      ? context.tr(
                        'search.empty.title',
                        fallback: 'No results found',
                      )
                      : '${results.length} ${context.tr('search.resultCount', fallback: 'results')}',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.mutedText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          Expanded(
            child:
                _controller.text.trim().isEmpty
                    ? _EmptySearchState(
                      icon: Icons.search_rounded,
                      title: context.tr(
                        'search.start',
                        fallback: 'Type to search',
                      ),
                    )
                    : results.isEmpty
                    ? _EmptySearchState(
                      icon: Icons.search_off_rounded,
                      title: context.tr(
                        'search.empty.title',
                        fallback: 'No results found',
                      ),
                      message: context.tr(
                        'search.empty.body',
                        fallback: 'Try a different search term.',
                      ),
                    )
                    : LayoutBuilder(
                      builder:
                          (context, constraints) => Center(
                            child: SizedBox(
                              width:
                                  constraints.maxWidth < 760
                                      ? constraints.maxWidth
                                      : 760,
                              child: ListView.separated(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  5,
                                  16,
                                  24,
                                ),
                                itemCount: results.length,
                                separatorBuilder:
                                    (_, __) => const SizedBox(height: 9),
                                itemBuilder:
                                    (context, index) => _SearchResultCard(
                                      result: results[index],
                                      onTap: () => _openResult(results[index]),
                                    ),
                              ),
                            ),
                          ),
                    ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, _SearchKind? kind) {
    final selected = _selectedKind == kind;
    return Padding(
      padding: const EdgeInsets.only(right: 7),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => setState(() => _selectedKind = kind),
        selectedColor: AppColors.gold,
        labelStyle: TextStyle(
          color: selected ? AppColors.brown : AppColors.ink,
          fontWeight: FontWeight.w700,
        ),
        side: const BorderSide(color: Color(0xFFEEDFCF)),
      ),
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({required this.result, required this.onTap});

  final _SearchResult result;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final kindLabel = switch (result.kind) {
      _SearchKind.place => context.tr('search.places', fallback: 'Place'),
      _SearchKind.tour => context.tr('search.tours', fallback: 'Tour'),
      _SearchKind.event => context.tr('search.events', fallback: 'Event'),
    };
    return Card(
      margin: EdgeInsets.zero,
      color: AppColors.surface,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: WclaAssetImage(
                  result.image,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  semanticLabel: result.title,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      result.kind == _SearchKind.place
                          ? result.subtitle
                          : kindLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptySearchState extends StatelessWidget {
  const _EmptySearchState({
    required this.icon,
    required this.title,
    this.message,
  });

  final IconData icon;
  final String title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 45, color: AppColors.copper.withValues(alpha: .7)),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: 5),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF756256)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
