import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences extends ChangeNotifier {
  static const _favoritesKey = 'favorite_place_ids';
  static const _localeKey = 'app_language';

  Set<String> _favoriteIds = {};
  Locale _locale = const Locale('en');
  SharedPreferences? _storage;
  Future<void>? _loadFuture;
  Object? _storageError;
  bool _isLoaded = false;
  bool _disposed = false;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  Locale get locale => _locale;
  Object? get storageError => _storageError;
  bool get isLoaded => _isLoaded;

  bool isFavorite(String placeId) => _favoriteIds.contains(placeId);

  Future<void> initialize() => _loadFuture ??= _load();

  Future<void> reload() async {
    _loadFuture = null;
    _isLoaded = false;
    _storageError = null;
    _notifyListeners();
    await initialize();
  }

  Future<void> _load() async {
    try {
      final storage = await SharedPreferences.getInstance();
      _storage = storage;
      _favoriteIds = (storage.getStringList(_favoritesKey) ?? const []).toSet();
      _locale = Locale(storage.getString(_localeKey) == 'ur' ? 'ur' : 'en');
      _storageError = null;
    } catch (error) {
      _storageError = error;
    } finally {
      _isLoaded = true;
      _notifyListeners();
    }
  }

  Future<void> toggleFavorite(String placeId) async {
    await initialize();
    final storage = _storage;
    if (storage == null) {
      throw StateError('Local preferences are unavailable.');
    }

    final previous = _favoriteIds;
    final updated = Set<String>.of(previous);
    if (!updated.add(placeId)) updated.remove(placeId);
    _favoriteIds = updated;
    _notifyListeners();

    try {
      final saved = await storage.setStringList(
        _favoritesKey,
        updated.toList()..sort(),
      );
      if (!saved) throw StateError('The favourite could not be saved.');
      _storageError = null;
    } catch (error) {
      _favoriteIds = previous;
      _storageError = error;
      _notifyListeners();
      rethrow;
    }
  }

  Future<void> setLanguage(Locale locale) async {
    if (locale.languageCode != 'en' && locale.languageCode != 'ur') {
      throw ArgumentError.value(locale, 'locale', 'Unsupported language.');
    }

    await initialize();
    final storage = _storage;
    if (storage == null) {
      throw StateError('Local preferences are unavailable.');
    }

    final previous = _locale;
    _locale = locale;
    _notifyListeners();

    try {
      final saved = await storage.setString(_localeKey, locale.languageCode);
      if (!saved) {
        throw StateError('The language preference could not be saved.');
      }
      _storageError = null;
    } catch (error) {
      _locale = previous;
      _storageError = error;
      _notifyListeners();
      rethrow;
    }
  }

  void _notifyListeners() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class AppPreferencesScope extends InheritedNotifier<AppPreferences> {
  const AppPreferencesScope({
    required AppPreferences preferences,
    required super.child,
    super.key,
  }) : super(notifier: preferences);

  static AppPreferences of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppPreferencesScope>();
    assert(
      scope != null,
      'AppPreferencesScope is missing from the widget tree.',
    );
    return scope!.notifier!;
  }
}
