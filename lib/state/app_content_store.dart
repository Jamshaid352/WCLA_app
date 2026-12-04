import 'package:flutter/widgets.dart';

import '../data/gallery_categories.dart';
import '../data/historical_places.dart';
import '../data/project_categories.dart';
import '../data/wcla_events.dart';
import '../data/wcla_tours.dart';
import '../models/gallery_category.dart';
import '../models/heritage_category.dart' as heritage_data;
import '../models/heritage_slide.dart' as slide_data;
import '../models/historical_place.dart';
import '../models/project_info.dart';
import '../models/wcla_event.dart';
import '../models/wcla_tour.dart';
import '../services/wcla_api_client.dart';

class AppContentStore extends ChangeNotifier {
  AppContentStore({required this.apiClient});

  static const collections = [
    'events',
    'tours',
    'places',
    'projects',
    'galleries',
    'heritage_categories',
    'heritage_slides',
    'transport',
    'shoot_rates',
    'publications',
    'virtual_tours',
    'site_content',
  ];

  final WclaApiClient apiClient;
  final Map<String, List<Map<String, dynamic>>> _remoteCollections = {};
  Object? _loadError;
  bool _isLoading = false;
  bool _disposed = false;

  Object? get loadError => _loadError;
  bool get isLoading => _isLoading;
  bool get hasRemoteContent => _remoteCollections.isNotEmpty;
  bool hasRemoteCollection(String collection) =>
      _remoteCollections.containsKey(collection);

  List<WclaEvent> get events => _items(
    'events',
    wclaEvents.map((item) => item.toJson()).toList(),
    WclaEvent.fromJson,
  );

  List<WclaTour> get tours => _items(
    'tours',
    wclaTours.map((item) => item.toJson()).toList(),
    WclaTour.fromJson,
  );

  List<HistoricalPlace> get places => _items(
    'places',
    historicalPlaces.map((item) => item.toJson()).toList(),
    HistoricalPlace.fromJson,
  );

  List<ProjectInfo> get projects => _items(
    'projects',
    projectCategories.map((item) => item.toJson()).toList(),
    ProjectInfo.fromJson,
  );

  List<GalleryCategory> get galleries => _items(
    'galleries',
    galleryCategories.map((item) => item.toJson()).toList(),
    GalleryCategory.fromJson,
  );

  List<heritage_data.HeritageCategory> get heritageCategories => _items(
    'heritage_categories',
    heritage_data.heritageCategories.map((item) => item.toJson()).toList(),
    heritage_data.HeritageCategory.fromJson,
  );

  List<slide_data.HeritageSlide> get heritageSlides => _items(
    'heritage_slides',
    slide_data.heritageSlides.map((item) => item.toJson()).toList(),
    slide_data.HeritageSlide.fromJson,
  );

  List<Map<String, dynamic>> records(String collection) {
    final remote = _remoteCollections[collection];
    if (remote != null) return List.unmodifiable(remote);
    return List.unmodifiable(_defaultRecords[collection] ?? const []);
  }

  String? textOverride(String key, String languageCode) {
    for (final record in records('site_content')) {
      final recordKey = record['key'] as String? ?? record['id'] as String?;
      if (recordKey == key &&
          (record['language'] as String? ?? 'en') == languageCode) {
        return record['value'] as String?;
      }
    }
    return null;
  }

  Map<String, List<Map<String, dynamic>>> get defaultRecords =>
      Map.unmodifiable(
        _defaultRecords.map(
          (key, value) => MapEntry(
            key,
            List<Map<String, dynamic>>.unmodifiable(value),
          ),
        ),
      );

  Future<void> refresh() async {
    if (!apiClient.isConfigured) return;
    _isLoading = true;
    _notify();
    final failures = <Object>[];
    await Future.wait(
      collections.map((collection) async {
        try {
          final records = await apiClient.fetchContent(collection);
          _remoteCollections[collection] = records;
        } on Exception catch (error) {
          failures.add(error);
        }
      }),
    );
    _loadError = failures.isEmpty ? null : failures.first;
    _isLoading = false;
    _notify();
  }

  Future<void> refreshAdminCollection(String collection) async {
    final records = await apiClient.fetchAdminContent(collection);
    _remoteCollections[collection] = records;
    _notify();
  }

  Future<void> importBundledContent({
    Map<String, List<Map<String, dynamic>>> extraRecords = const {},
  }) async {
    for (final collection in collections) {
      final records =
          extraRecords[collection] ?? _defaultRecords[collection] ?? const [];
      if (records.isNotEmpty &&
          (await apiClient.fetchAdminContent(collection)).isEmpty) {
        await apiClient.seedContent(collection, records);
      }
    }
    await refresh();
  }

  List<T> _items<T>(
    String collection,
    List<Map<String, dynamic>> fallback,
    T Function(Map<String, dynamic>) decode,
  ) {
    final records = _remoteCollections[collection] ?? fallback;
    return List.unmodifiable(records.map(decode));
  }

  Map<String, List<Map<String, dynamic>>> get _defaultRecords => {
    'events': wclaEvents.map((item) => item.toJson()).toList(),
    'tours': wclaTours.map((item) => item.toJson()).toList(),
    'places': historicalPlaces.map((item) => item.toJson()).toList(),
    'projects': projectCategories.map((item) => item.toJson()).toList(),
    'galleries': galleryCategories.map((item) => item.toJson()).toList(),
    'heritage_categories': heritage_data.heritageCategories
        .map((item) => item.toJson())
        .toList(),
    'heritage_slides': slide_data.heritageSlides
        .map((item) => item.toJson())
        .toList(),
    'transport': [
      {
        'id': 'coaster',
        'title': 'Coaster',
        'image': 'assets/transport/coaster.jpg',
        'duration': '3 hours',
        'capacity': '22 seats + 4 folding seats',
        'startPoint': 'PWCA Head Office',
        'listedPrice': 'Rs. 25,000',
        'url': 'https://walledcitylahore.gop.pk/tourist-transport/coaster/',
      },
      {
        'id': 'hiace',
        'title': 'Hiace',
        'image': 'assets/transport/hiace.png',
        'duration': '3 hours',
        'capacity': '16 seats',
        'startPoint': 'PWCA Head Office',
        'listedPrice': 'Rs. 15,000',
        'url': 'https://walledcitylahore.gop.pk/tourist-transport/hiace/',
      },
      {
        'id': 'rickshaw',
        'title': 'Rickshaw',
        'image': 'assets/transport/rickshaw.jpg',
        'duration': '1–2 hours',
        'capacity': '6 seats',
        'startPoint': 'PHA & Delhi Gate',
        'listedPrice': 'Rs. 2,000',
        'url': 'https://walledcitylahore.gop.pk/tourist-transport/rikshaw/',
      },
    ],
    'publications': [
      {
        'id': 'books',
        'title': 'Books',
        'description': 'Books about Lahore’s historic places and heritage.',
        'image': 'assets/projects/research/books.png',
        'url': 'https://walledcitylahore.gop.pk/research-publication/books/',
      },
      {
        'id': 'brochures',
        'title': 'Brochures',
        'description': 'WCLA brochures and visitor reference material.',
        'image': 'assets/projects/research/brochures.png',
        'url':
            'https://walledcitylahore.gop.pk/research-publication/brochures/',
      },
      {
        'id': 'research-papers',
        'title': 'Research Papers',
        'description': 'Research on historic buildings, conservation and Lahore.',
        'image': 'assets/projects/research/research-papers.png',
        'url':
            'https://walledcitylahore.gop.pk/research-publication/research-papers/',
      },
      {
        'id': 'maps',
        'title': 'Maps',
        'description': 'Maps for exploring Lahore’s heritage and historic areas.',
        'image': 'assets/projects/research/maps.png',
        'url': 'https://walledcitylahore.gop.pk/research-publication/maps/',
      },
    ],
    'virtual_tours': [
      {
        'id': 'royal-trail',
        'title': 'Royal Trail',
        'description':
            'Explore the Royal Trail through an interactive 360° heritage experience.',
        'image': 'assets/heritage/royal-trail.jpg',
        'url': 'https://virtual-tour.walledcitylahore.gop.pk/',
      },
    ],
    'shoot_rates': const [],
    'site_content': const [],
  };

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    apiClient.close();
    super.dispose();
  }
}

class AppContentScope extends InheritedNotifier<AppContentStore> {
  const AppContentScope({
    required AppContentStore store,
    required super.child,
    super.key,
  }) : super(notifier: store);

  static AppContentStore of(BuildContext context) {
    final scope = maybeOf(context);
    assert(scope != null, 'AppContentScope is missing from the widget tree.');
    return scope!;
  }

  static AppContentStore? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppContentScope>()?.notifier;
}
