import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

import 'package:wcla/data/historical_places.dart';
import 'package:wcla/data/project_categories.dart';
import 'package:wcla/data/wcla_events.dart';
import 'package:wcla/data/wcla_tours.dart';
import 'package:wcla/main.dart';
import 'package:wcla/models/heritage_category.dart';
import 'package:wcla/navigation/app_navigation_shell.dart';
import 'package:wcla/screens/event_details_screen.dart';
import 'package:wcla/screens/events_screen.dart';
import 'package:wcla/screens/about_pwca_screen.dart';
import 'package:wcla/screens/app_splash_screen.dart';
import 'package:wcla/screens/contact_us_screen.dart';
import 'package:wcla/screens/heritage_map_screen.dart';
import 'package:wcla/screens/heritage_category_screen.dart';
import 'package:wcla/screens/heritage_details_screen.dart';
import 'package:wcla/screens/heritage_explore_screen.dart';
import 'package:wcla/screens/heritage_place_details_screen.dart';
import 'package:wcla/screens/historical_place_details_screen.dart';
import 'package:wcla/screens/historical_places_screen.dart';
import 'package:wcla/screens/language_screen.dart';
import 'package:wcla/screens/gallery_category_screen.dart';
import 'package:wcla/screens/gallery_image_viewer_screen.dart';
import 'package:wcla/screens/gallery_screen.dart';
import 'package:wcla/screens/more_screen.dart';
import 'package:wcla/screens/project_category_screen.dart';
import 'package:wcla/screens/projects_screen.dart';
import 'package:wcla/screens/saved_places_screen.dart';
import 'package:wcla/screens/search_screen.dart';
import 'package:wcla/screens/shop_bookings_screen.dart';
import 'package:wcla/screens/shoot_rates_screen.dart';
import 'package:wcla/screens/tour_details_screen.dart';
import 'package:wcla/screens/tours_screen.dart';
import 'package:wcla/screens/virtual_tours_screen.dart';
import 'package:wcla/utils/in_app_browser.dart';
import 'package:wcla/widgets/notification_settings_sheet.dart';
import 'support/fake_webview_platform.dart';

const _urlLauncherChannel = MethodChannel('plugins.flutter.io/url_launcher');
const _shareChannel = MethodChannel('dev.fluttercommunity.plus/share');
List<String>? _inAppBrowserUrlCapture;
List<Object?>? _inAppBrowserModeCapture;
List<bool>? _inAppBrowserZoomCapture;

List<String> _captureUrlLaunches({List<Object?>? useWebViewFlags}) {
  final urls = <String>[];
  _inAppBrowserUrlCapture = urls;
  _inAppBrowserModeCapture = useWebViewFlags;
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(_urlLauncherChannel, (call) async {
        final arguments = call.arguments as Map<dynamic, dynamic>;
        urls.add(arguments['url'] as String);
        useWebViewFlags?.add(arguments['useWebView']);
        return true;
      });
  addTearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_urlLauncherChannel, null),
  );
  return urls;
}

List<String> _captureShares() {
  final messages = <String>[];
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(_shareChannel, (call) async {
        messages.add(
          (call.arguments as Map<dynamic, dynamic>)['text'] as String,
        );
        return 'shared';
      });
  addTearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_shareChannel, null),
  );
  return messages;
}

Future<void> _pumpWclaApp(WidgetTester tester) async {
  await tester.pumpWidget(const WclaApp());
  await tester.pumpAndSettle();
}

Future<void> _popMaterialRoute(WidgetTester tester) async {
  final closeBrowser = find.byKey(const ValueKey('close-in-app-browser'));
  if (closeBrowser.evaluate().isNotEmpty) {
    await tester.tap(closeBrowser);
  } else {
    final navigators = find.byType(Navigator);
    var popped = false;
    for (var index = navigators.evaluate().length - 1; index >= 0; index--) {
      final navigator = tester.state<NavigatorState>(navigators.at(index));
      if (navigator.canPop()) {
        navigator.pop();
        popped = true;
        break;
      }
    }
    expect(popped, isTrue);
  }
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    WebViewPlatform.instance = FakeWebViewPlatform(
      onLoadRequest: (uri) {
        _inAppBrowserUrlCapture?.add(uri.toString());
        _inAppBrowserModeCapture?.add(true);
      },
      onZoomEnabled: (enabled) => _inAppBrowserZoomCapture?.add(enabled),
    );
  });

  testWidgets('home screen presents WCLA heritage destinations', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    expect(find.text('Discover the Walled City of Lahore'), findsOneWidget);
    expect(find.text('About Our Projects'), findsOneWidget);
    expect(find.text('Cultural Events'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('home-event-card-chandni-raatain')),
      findsOneWidget,
    );
    expect(find.text('What to See in Lahore'), findsOneWidget);
    expect(find.text('PRESERVING OUR HERITAGE'), findsOneWidget);
    expect(find.text('Lahore Fort'), findsOneWidget);
    expect(find.text('Shalimar Garden'), findsOneWidget);
  });

  testWidgets('home uses the WCLA logo as its decorative brand mark', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    expect(find.byKey(const ValueKey('home-wcla-brand-mark')), findsOneWidget);
    expect(find.byIcon(Icons.auto_awesome), findsNothing);
  });

  testWidgets('home header and heritage tagline fit a narrow portrait screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await _pumpWclaApp(tester);

    expect(find.text('PUNJAB WALLED CITIES'), findsOneWidget);
    expect(find.text('& HERITAGE AREAS AUTHORITY'), findsOneWidget);
    expect(find.text('PRESERVING OUR HERITAGE'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('notification settings are opt-in and available from home', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();

    expect(find.byType(NotificationSettingsSheet), findsOneWidget);
    expect(find.byType(SwitchListTile), findsNWidgets(2));
    expect(find.text('Daily heritage tip'), findsOneWidget);
    expect(find.text('Chandni Raatain reminder'), findsOneWidget);
    final chandniSwitch = tester.widget<SwitchListTile>(
      find.widgetWithText(SwitchListTile, 'Chandni Raatain reminder'),
    );
    expect(chandniSwitch.value, isFalse);
  });

  testWidgets('web links open in a partial-height in-app browser', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    final zoomSettings = <bool>[];
    _inAppBrowserZoomCapture = zoomSettings;
    addTearDown(() => _inAppBrowserZoomCapture = null);
    const uri = 'https://walledcitylahore.gop.pk/gates/';
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder:
              (context) => Center(
                child: FilledButton(
                  onPressed: () => launchInAppBrowser(context, Uri.parse(uri)),
                  child: const Text('Open'),
                ),
              ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final browser = find.byKey(const ValueKey('in-app-browser:$uri'));
    expect(browser, findsOneWidget);
    expect(urls, contains(uri));
    expect(zoomSettings, contains(true));
    expect(find.text('More to explore'), findsOneWidget);
    expect(
      tester.getSize(browser).height,
      lessThan(tester.view.physicalSize.height * 0.8),
    );
  });

  test('official heritage listings include all monuments and bazaars', () {
    final monuments = heritageCategories.singleWhere(
      (category) => category.id == 'monuments',
    );
    expect(
      monuments.places.map((place) => place.id),
      unorderedEquals([
        'lahore-fort',
        'badshahi-mosque',
        'wazir-khan-mosque',
        'shahi-hammam',
        'hazuri-bagh',
        'ranjit-singh-samadhi',
        'baoli-bagh',
        'chitta-gate',
        'dina-nath-well',
        'fakir-khana-museum',
        'wazir-khan-baradari',
        'tomb-qutbuddin-aibak',
        'shalimar-gardens',
        'tomb-anarkali',
        'tomb-general-allard',
        'shahdara-complex',
        'tomb-asif-khan',
        'tomb-jahangir',
        'tomb-noor-jahan',
        'akbari-sarai',
        'sunehri-mosque',
        'mariam-zamani-mosque',
        'masjid-kharasian',
        'niween-masjid',
      ]),
    );

    final bazaars = heritageCategories.singleWhere(
      (category) => category.id == 'bazaars',
    );
    expect(
      bazaars.places.map((place) => place.id),
      unorderedEquals([
        'anarkali-bazaar',
        'liberty-market',
        'ichra-bazaar',
        'baghbanpura-bazaar',
        'dharampura-bazaar',
        'sadar-bazaar-lahore',
        'mm-alam-road',
      ]),
    );
    expect(bazaars.officialUrl, 'https://walledcitylahore.gop.pk/bazaars2/');
  });

  test('each heritage entry has a distinct image within its collection', () {
    for (final category in heritageCategories) {
      expect(
        category.places.map((place) => place.imageAsset).toSet(),
        hasLength(category.places.length),
        reason: '${category.title} reuses a place photo.',
      );
    }
  });

  testWidgets('branded splash transitions to the app navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WclaApp());

    expect(find.byType(AppSplashScreen), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(AppNavigationShell), findsOneWidget);
  });

  testWidgets('official tour listings open details without stale facts', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    await _pumpWclaApp(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-3')));
    await tester.pumpAndSettle();

    final toursList = find.byKey(const ValueKey('tours-list'));
    final toursScrollable = find.descendant(
      of: toursList,
      matching: find.byType(Scrollable),
    );
    final bhattiCard = find.byKey(
      const ValueKey('tour-card-bhatti-chelsea-of-lahore'),
    );
    await tester.scrollUntilVisible(
      bhattiCard,
      240,
      scrollable: toursScrollable.first,
    );
    await tester.ensureVisible(bhattiCard);
    await tester.pumpAndSettle();
    await tester.tap(bhattiCard);
    await tester.pumpAndSettle();
    await tester.drag(
      find.byKey(const ValueKey('tour-details-list-bhatti-chelsea-of-lahore')),
      const Offset(0, -450),
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('tour-title-bhatti-chelsea-of-lahore')),
      findsOneWidget,
    );
    expect(
      find.textContaining('currently marks this tour as out of stock'),
      findsOneWidget,
    );
    await tester.tap(
      find.byKey(const ValueKey('book-tour-bhatti-chelsea-of-lahore')),
    );
    await tester.pumpAndSettle();
    expect(
      urls,
      contains(
        'https://walledcitylahore.gop.pk/product/bhatti-the-chelsea-of-lahore/',
      ),
    );

    await _popMaterialRoute(tester);
    await _popMaterialRoute(tester);
    final fortFreightCard = find.byKey(
      const ValueKey('tour-card-fort-freight'),
    );
    await tester.scrollUntilVisible(
      fortFreightCard,
      240,
      scrollable: toursScrollable.first,
    );
    await tester.ensureVisible(fortFreightCard);
    await tester.pumpAndSettle();
    await tester.tap(fortFreightCard);
    await tester.pumpAndSettle();
    await tester.drag(
      find.byKey(const ValueKey('tour-details-list-fort-freight')),
      const Offset(0, -450),
    );
    await tester.pumpAndSettle();
    expect(find.text('Price'), findsNothing);
    expect(find.text('Time'), findsNothing);
    expect(
      find.textContaining('outdated date and conflicting tour copy'),
      findsOneWidget,
    );
  });

  testWidgets('destination can be saved as a favorite', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    final saveButton = find.byTooltip('Save place').first;
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });

  testWidgets('saved places persist and appear in the saved places screen', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.pumpAndSettle();

    final saveButton = find.byTooltip('Save place').first;
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    final storage = await SharedPreferences.getInstance();
    expect(
      storage.getStringList('favorite_place_ids'),
      contains('lahore-fort'),
    );

    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();
    final savedItem = find.byKey(const ValueKey('more-saved'));
    await tester.scrollUntilVisible(
      savedItem,
      240,
      scrollable:
          find
              .descendant(
                of: find.byType(MoreScreen),
                matching: find.byType(Scrollable),
              )
              .first,
    );
    await tester.tap(savedItem);
    await tester.pumpAndSettle();

    expect(find.byType(SavedPlacesScreen), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(SavedPlacesScreen),
        matching: find.byKey(const ValueKey('destination-card-lahore-fort')),
      ),
      findsOneWidget,
    );
  });

  testWidgets('saved place removal requires confirmation', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.pumpAndSettle();

    final saveButton = find.byTooltip('Save place').first;
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();

    final savedItem = find.byKey(const ValueKey('more-saved'));
    await tester.scrollUntilVisible(
      savedItem,
      240,
      scrollable:
          find
              .descendant(
                of: find.byType(MoreScreen),
                matching: find.byType(Scrollable),
              )
              .first,
    );
    await tester.tap(savedItem);
    await tester.pumpAndSettle();

    final removeButton = find.byTooltip('Remove from saved places').last;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();
    expect(find.text('Remove saved place?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(SavedPlacesScreen),
        matching: find.byKey(const ValueKey('destination-card-lahore-fort')),
      ),
      findsOneWidget,
    );

    await tester.tap(removeButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove from saved places').last);
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(SavedPlacesScreen),
        matching: find.byKey(const ValueKey('destination-card-lahore-fort')),
      ),
      findsNothing,
    );
  });

  testWidgets(
    'search filters local heritage data and opens its detail screen',
    (WidgetTester tester) async {
      await _pumpWclaApp(tester);
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      expect(find.byType(SearchScreen), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'History By Night');
      await tester.pumpAndSettle();

      final result = find.text('History By Night').last;
      expect(result, findsOneWidget);
      await tester.tap(result);
      await tester.pumpAndSettle();

      expect(find.byType(TourDetailsScreen), findsOneWidget);
      final tourTitle = find.byKey(
        const ValueKey('tour-title-history-by-night'),
      );
      await tester.scrollUntilVisible(
        tourTitle,
        240,
        scrollable: find.descendant(
          of: find.byKey(const ValueKey('tour-details-list-history-by-night')),
          matching: find.byType(Scrollable),
        ),
      );
      expect(tourTitle, findsOneWidget);

      await _popMaterialRoute(tester);
      await tester.enterText(find.byType(TextField), 'Lahore Fort');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lahore Fort').last);
      await tester.pumpAndSettle();
      expect(find.byType(HistoricalPlaceDetailsScreen), findsOneWidget);

      await _popMaterialRoute(tester);
      await tester.enterText(find.byType(TextField), 'Dastan Goi');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dastan Goi').last);
      await tester.pumpAndSettle();
      expect(find.byType(EventDetailsScreen), findsOneWidget);

      await _popMaterialRoute(tester);
      await tester.enterText(find.byType(TextField), 'no matching heritage');
      await tester.pumpAndSettle();
      expect(find.text('No results found'), findsWidgets);
    },
  );

  testWidgets('language selection translates app navigation and persists', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();
    final languageItem = find.byKey(const ValueKey('more-language'));
    final moreList =
        find
            .descendant(
              of: find.byType(MoreScreen),
              matching: find.byType(Scrollable),
            )
            .first;
    await tester.scrollUntilVisible(languageItem, 240, scrollable: moreList);
    await tester.drag(moreList, const Offset(0, 160));
    await tester.pumpAndSettle();
    await tester.tap(languageItem);
    await tester.pumpAndSettle();
    expect(find.byType(LanguageScreen), findsOneWidget);

    await tester.tap(find.text('Urdu'));
    await tester.pumpAndSettle();

    expect(find.text('مزید'), findsWidgets);
    expect(find.text('ورثہ'), findsOneWidget);
    final storage = await SharedPreferences.getInstance();
    expect(storage.getString('app_language'), 'ur');
  });

  testWidgets('each project card opens its category detail screen', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    for (final project in projectCategories) {
      final card = find.byKey(ValueKey('project-card-${project.title}'));
      await tester.ensureVisible(card);
      await tester.tap(card);
      await tester.pumpAndSettle();

      expect(find.byType(ProjectCategoryScreen), findsOneWidget);
      final projectList =
          find
              .descendant(
                of: find.byType(ProjectCategoryScreen),
                matching: find.byType(Scrollable),
              )
              .first;
      await tester.scrollUntilVisible(
        find.text('Project details'),
        250,
        scrollable: projectList,
      );
      expect(find.text('Project details'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('See more'),
        250,
        scrollable: projectList,
      );
      expect(find.text('See more'), findsOneWidget);

      await _popMaterialRoute(tester);
    }
  });

  testWidgets('projects View All opens the complete projects screen', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.ensureVisible(find.text('View All').first);
    await tester.tap(find.text('View All').first);
    await tester.pumpAndSettle();

    expect(find.byType(ProjectsScreen), findsOneWidget);
    for (final project in projectCategories) {
      expect(
        find.byKey(ValueKey('project-card-${project.title}')),
        findsOneWidget,
      );
    }
  });

  testWidgets('Shop & Bookings opens official pages and local shoot rates', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    await _pumpWclaApp(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();

    final moreList =
        find
            .descendant(
              of: find.byType(MoreScreen),
              matching: find.byWidgetPredicate(
                (widget) =>
                    widget is Scrollable &&
                    widget.axisDirection == AxisDirection.down,
              ),
            )
            .first;
    final shopItem = find.byKey(const ValueKey('more-shop'));
    await tester.scrollUntilVisible(shopItem, 240, scrollable: moreList);
    await tester.tap(shopItem);
    await tester.pumpAndSettle();
    expect(find.byType(ShopBookingsScreen), findsOneWidget);

    const destinations = {
      'shop': 'https://walledcitylahore.gop.pk/shop/',
      'tours': 'https://walledcitylahore.gop.pk/book-tours/',
      'events': 'https://walledcitylahore.gop.pk/events/',
    };
    final shopList =
        find
            .descendant(
              of: find.byType(ShopBookingsScreen),
              matching: find.byWidgetPredicate(
                (widget) =>
                    widget is Scrollable &&
                    widget.axisDirection == AxisDirection.down,
              ),
            )
            .first;
    for (final entry in destinations.entries) {
      final button = find.byKey(ValueKey('shop-open-${entry.key}'));
      await tester.scrollUntilVisible(button, 220, scrollable: shopList);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(urls, contains(entry.value));
      await tester.tap(find.byKey(const ValueKey('close-in-app-browser')));
      await tester.pumpAndSettle();
    }

    final shootRatesButton = find.byKey(
      const ValueKey('shop-open-shoot-rates'),
    );
    await tester.scrollUntilVisible(
      shootRatesButton,
      220,
      scrollable: shopList,
    );
    await tester.tap(shootRatesButton);
    await tester.pumpAndSettle();
    expect(find.byType(ShootRatesScreen), findsOneWidget);
    expect(
      find.byKey(const ValueKey('shoot-rate-inside-lahore-fort-bridal')),
      findsOneWidget,
    );

    await tester.tap(
      find.byKey(const ValueKey('shoot-rate-category-commercial')),
    );
    await tester.pumpAndSettle();
    final commercialRate = find.byKey(
      const ValueKey('shoot-rate-deewan-e-khaas-commercial'),
    );
    expect(commercialRate, findsOneWidget);
    await tester.tap(
      find.byKey(const ValueKey('shoot-rate-book-deewan-e-khaas-commercial')),
    );
    await tester.pumpAndSettle();
    expect(
      urls,
      contains(
        'https://walledcitylahore.gop.pk/product/deewan-e-khaas-commercial/',
      ),
    );
    await tester.tap(find.byKey(const ValueKey('close-in-app-browser')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('shoot-rates-official-page')));
    await tester.pumpAndSettle();
    expect(urls, contains('https://walledcitylahore.gop.pk/shoot-rates/'));
    await tester.tap(find.byKey(const ValueKey('close-in-app-browser')));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton).last);
    await tester.pumpAndSettle();
  });

  testWidgets('Volunteer and live event calendar links open official pages', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    await _pumpWclaApp(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();

    final moreList =
        find
            .descendant(
              of: find.byType(MoreScreen),
              matching: find.byWidgetPredicate(
                (widget) =>
                    widget is Scrollable &&
                    widget.axisDirection == AxisDirection.down,
              ),
            )
            .first;
    final volunteerItem = find.byKey(const ValueKey('more-volunteer'));
    await tester.scrollUntilVisible(volunteerItem, 240, scrollable: moreList);
    await tester.tap(volunteerItem);
    await tester.pumpAndSettle();
    expect(
      urls,
      contains('https://walledcitylahore.gop.pk/become-a-volunteer/'),
    );
    await tester.tap(find.byKey(const ValueKey('close-in-app-browser')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('bottom-tab-2')));
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('open-official-events-calendar')),
    );
    await tester.pumpAndSettle();
    expect(urls, contains('https://walledcitylahore.gop.pk/events/'));
    await tester.tap(find.byKey(const ValueKey('close-in-app-browser')));
    await tester.pumpAndSettle();
  });

  testWidgets('More and drawer open the About and Contact screens', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    await _pumpWclaApp(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('more-about')));
    await tester.pumpAndSettle();

    expect(find.byType(AboutPwcaScreen), findsOneWidget);
    final aboutList = find.descendant(
      of: find.byType(AboutPwcaScreen),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.text('Our history'),
      240,
      scrollable: aboutList.first,
    );
    expect(find.text('Our history'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Our mandate'),
      240,
      scrollable: aboutList.first,
    );
    expect(find.text('Our mandate'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Continue reading'),
      240,
      scrollable: aboutList.first,
    );
    await tester.tap(find.text('Continue reading'));
    await tester.pumpAndSettle();
    expect(urls, contains('https://walledcitylahore.gop.pk/about-pwca/'));

    await _popMaterialRoute(tester);
    await _popMaterialRoute(tester);
    final moreList =
        find
            .descendant(
              of: find.byType(MoreScreen),
              matching: find.byType(Scrollable),
            )
            .first;
    final contactItem = find.byKey(const ValueKey('more-contact'));
    await tester.scrollUntilVisible(contactItem, 240, scrollable: moreList);
    await tester.ensureVisible(contactItem);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact Us'));
    await tester.pumpAndSettle();
    expect(find.byType(ContactUsScreen), findsOneWidget);
    expect(find.text('+92 42 99204216'), findsOneWidget);
    expect(find.text('walledcitylahore@gmail.com'), findsOneWidget);
    expect(find.text('54 Lawrence Road, Lahore, Pakistan'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('open-official-contact-page')));
    await tester.pumpAndSettle();
    expect(urls, contains('https://walledcitylahore.gop.pk/contact/'));

    await _popMaterialRoute(tester);
    await _popMaterialRoute(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-0')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact').last);
    await tester.pumpAndSettle();
    expect(find.byType(ContactUsScreen), findsOneWidget);
  });

  testWidgets('place share and directions invoke their platform actions', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    final shares = _captureShares();
    await _pumpWclaApp(tester);
    final fortCard = find.byKey(const ValueKey('destination-card-lahore-fort'));
    await tester.ensureVisible(fortCard);
    await tester.tap(fortCard);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Share'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Share'));
    await tester.pumpAndSettle();
    expect(shares, hasLength(1));
    expect(shares.single, contains('Lahore Fort'));
    expect(
      shares.single,
      contains('https://walledcitylahore.gop.pk/lahore-fort/'),
    );

    await tester.ensureVisible(find.text('Directions'));
    await tester.tap(find.text('Directions'));
    await tester.pumpAndSettle();
    expect(
      urls,
      contains(
        'https://www.google.com/maps/dir/?api=1&destination=31.5881898%2C74.3149994',
      ),
    );
  });

  testWidgets('historical place cards open distinct details and save state', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    final fortCard = find.byKey(const ValueKey('destination-card-lahore-fort'));
    await tester.ensureVisible(fortCard);
    await tester.tap(fortCard);
    await tester.pumpAndSettle();

    expect(find.byType(HistoricalPlaceDetailsScreen), findsOneWidget);
    expect(find.text('A layered Mughal citadel'), findsOneWidget);
    expect(find.textContaining('UNESCO World Heritage Site'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('place-gallery-lahore-fort')),
      findsOneWidget,
    );
    expect(find.text('Location & address'), findsOneWidget);
    expect(find.text('Directions'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);

    await tester.tap(find.byTooltip('Save place'));
    await tester.pump();
    expect(find.byTooltip('Remove from saved places'), findsOneWidget);

    await _popMaterialRoute(tester);
    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });

  testWidgets('View All opens the complete historical places list', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.ensureVisible(find.text('View All').last);
    await tester.tap(find.text('View All').last);
    await tester.pumpAndSettle();

    expect(find.byType(HistoricalPlacesScreen), findsOneWidget);
    expect(historicalPlaces.length, greaterThan(2));

    final shahdaraCard = find.byKey(
      const ValueKey('destination-card-shahdara-complex'),
    );
    await tester.scrollUntilVisible(
      shahdaraCard,
      250,
      scrollable:
          find
              .descendant(
                of: find.byType(HistoricalPlacesScreen),
                matching: find.byType(Scrollable),
              )
              .first,
    );
    await tester.tapAt(tester.getTopLeft(shahdaraCard) + const Offset(20, 20));
    await tester.pumpAndSettle();

    expect(find.byType(HistoricalPlaceDetailsScreen), findsOneWidget);
    expect(
      find.text('A Mughal funerary landscape by the Ravi'),
      findsOneWidget,
    );
    expect(find.textContaining('tombs of Emperor Jahangir'), findsOneWidget);
  });

  testWidgets('Tours navigation opens tour cards and published details', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.tap(find.text('Tours').last);
    await tester.pumpAndSettle();

    expect(find.byType(ToursScreen), findsOneWidget);
    expect(wclaTours, hasLength(14));

    final tourCard = find.byKey(
      const ValueKey('tour-card-wekh-androon-lahore'),
    );
    await tester.ensureVisible(tourCard);
    await tester.tap(tourCard);
    await tester.pumpAndSettle();

    expect(find.byType(TourDetailsScreen), findsOneWidget);
    expect(
      tester.widget<TourDetailsScreen>(find.byType(TourDetailsScreen)).tour.id,
      'wekh-androon-lahore',
    );
    final tourTitle = find.byKey(
      const ValueKey('tour-title-wekh-androon-lahore'),
    );
    await tester.scrollUntilVisible(
      tourTitle,
      250,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('tour-details-list-wekh-androon-lahore')),
        matching: find.byType(Scrollable),
      ),
    );
    expect(tourTitle, findsOneWidget);
    expect(find.text('Rs. 2,500'), findsOneWidget);
    expect(find.text('10:00 AM – 2:00 PM'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('book-tour-wekh-androon-lahore')),
      findsOneWidget,
    );

    await _popMaterialRoute(tester);

    final shalimar = wclaTours.singleWhere(
      (tour) => tour.id == 'shalimar-ki-sair',
    );
    expect(shalimar.price, isNull);
    expect(shalimar.bookingUrl, isNull);
  });

  testWidgets('Events navigation opens event details without invented dates', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.tap(find.text('Events').last);
    await tester.pumpAndSettle();

    expect(find.byType(EventsScreen), findsOneWidget);
    expect(wclaEvents, hasLength(14));

    final eventCard = find.byKey(const ValueKey('event-card-dastan-goi'));
    await tester.scrollUntilVisible(
      eventCard,
      200,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('events-list')),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.ensureVisible(eventCard);
    await tester.pumpAndSettle();
    await tester.tap(eventCard);
    await tester.pumpAndSettle();

    expect(find.byType(EventDetailsScreen), findsOneWidget);
    final eventTitle = find.byKey(const ValueKey('event-title-dastan-goi'));
    await tester.scrollUntilVisible(
      eventTitle,
      250,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('event-details-list-dastan-goi')),
        matching: find.byType(Scrollable),
      ),
    );
    expect(eventTitle, findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('view-event-dastan-goi')),
        matching: find.text('See more'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('book-event-dastan-goi')),
        matching: find.text('Continue booking'),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('No booking has been made'), findsOneWidget);
  });

  testWidgets('Chandni Raatain shows current schedule and booking link', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    await _pumpWclaApp(tester);
    await tester.tap(find.text('Events').last);
    await tester.pumpAndSettle();
    expect(find.byType(EventsScreen), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('event-card-chandni-raatain')));
    await tester.pumpAndSettle();
    expect(find.byType(EventDetailsScreen), findsOneWidget);
    final event =
        tester
            .widget<EventDetailsScreen>(find.byType(EventDetailsScreen))
            .event;
    expect(event.id, 'chandni-raatain');
    expect(event.schedule, 'Every Saturday from 31 October 2026');

    await tester.drag(
      find.byKey(const ValueKey('event-details-list-chandni-raatain')),
      const Offset(0, -450),
    );
    await tester.pumpAndSettle();
    final schedule = find.textContaining('Every Saturday from 31 October 2026');
    expect(schedule, findsOneWidget);
    expect(find.textContaining('Confirm the latest details'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('book-event-chandni-raatain')));
    await tester.pumpAndSettle();
    expect(
      urls,
      contains('https://chandniraatain.com/product/chandni-raatain/'),
    );
  });

  testWidgets('tour, event and virtual-tour actions open official URLs', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    await _pumpWclaApp(tester);

    await tester.tap(find.text('Tours').last);
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('tour-card-wekh-androon-lahore')),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('book-tour-wekh-androon-lahore')),
    );
    await tester.pumpAndSettle();
    expect(
      urls,
      contains('https://walledcitylahore.gop.pk/product/wekh-androon-lahore/'),
    );

    await _popMaterialRoute(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();
    final moreList =
        find
            .descendant(
              of: find.byType(MoreScreen),
              matching: find.byType(Scrollable),
            )
            .first;
    final virtualToursItem = find.byKey(const ValueKey('more-virtual-tours'));
    await tester.scrollUntilVisible(
      virtualToursItem,
      240,
      scrollable: moreList,
    );
    await tester.tap(virtualToursItem);
    await tester.pumpAndSettle();
    expect(find.byType(VirtualToursScreen), findsOneWidget);
    final virtualTourButton = find.byKey(
      const ValueKey('open-royal-trail-virtual-tour'),
    );
    await tester.scrollUntilVisible(
      virtualTourButton,
      240,
      scrollable:
          find
              .descendant(
                of: find.byType(VirtualToursScreen),
                matching: find.byType(Scrollable),
              )
              .first,
    );
    await tester.tap(virtualTourButton);
    await tester.pumpAndSettle();
    expect(urls, contains('https://virtual-tour.walledcitylahore.gop.pk/'));

    await _popMaterialRoute(tester);
    await tester.tap(find.text('Events').last);
    await tester.pumpAndSettle();
    final dastanGoiCard = find.byKey(const ValueKey('event-card-dastan-goi'));
    await tester.scrollUntilVisible(
      dastanGoiCard,
      200,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('events-list')),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.ensureVisible(dastanGoiCard);
    await tester.pumpAndSettle();
    await tester.tap(dastanGoiCard);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('book-event-dastan-goi')));
    await tester.pumpAndSettle();
    expect(urls, contains('https://walledcitylahore.gop.pk/dastan-goi-event/'));
    expect(find.textContaining('No booking link was listed'), findsOneWidget);
  });

  testWidgets('map markers reveal place details and open directions', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    await _pumpWclaApp(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();

    final moreList =
        find
            .descendant(
              of: find.byType(MoreScreen),
              matching: find.byType(Scrollable),
            )
            .first;
    final mapItem = find.byKey(const ValueKey('more-map'));
    await tester.scrollUntilVisible(mapItem, 240, scrollable: moreList);
    await tester.ensureVisible(mapItem);
    await tester.pumpAndSettle();
    await tester.tap(mapItem);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(HeritageMapScreen), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('map-marker-shalimar-garden')));
    await tester.pump();
    expect(find.text('Open directions'), findsOneWidget);
    await tester.tap(find.text('Open directions'));
    await tester.pump();
    expect(
      urls,
      contains(
        'https://www.google.com/maps/dir/?api=1&destination=31.5871289%2C74.3821585',
      ),
    );
  });

  testWidgets('current Chandni Raatain listing opens its official booking', (
    WidgetTester tester,
  ) async {
    final urls = _captureUrlLaunches();
    await _pumpWclaApp(tester);
    await tester.tap(find.text('Tours').last);
    await tester.pumpAndSettle();

    final tourCard = find.byKey(const ValueKey('tour-card-chandni-raatain'));
    await tester.scrollUntilVisible(
      tourCard,
      240,
      scrollable:
          find
              .descendant(
                of: find.byType(ToursScreen),
                matching: find.byWidgetPredicate(
                  (widget) =>
                      widget is Scrollable &&
                      widget.axisDirection == AxisDirection.down,
                ),
              )
              .first,
    );
    await tester.ensureVisible(tourCard);
    await tester.pumpAndSettle();
    await tester.tap(tourCard);
    await tester.pumpAndSettle();
    expect(find.byType(TourDetailsScreen), findsOneWidget);
    final title = find.byKey(const ValueKey('tour-title-chandni-raatain'));
    await tester.scrollUntilVisible(
      title,
      240,
      scrollable:
          find
              .descendant(
                of: find.byKey(
                  const ValueKey('tour-details-list-chandni-raatain'),
                ),
                matching: find.byType(Scrollable),
              )
              .first,
    );
    expect(title, findsOneWidget);
    expect(find.text('Rs. 2,500 per person'), findsOneWidget);
    expect(find.text('7:00 PM – 9:30 PM'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('book-tour-chandni-raatain')));
    await tester.pumpAndSettle();
    expect(
      urls,
      contains('https://chandniraatain.com/product/chandni-raatain/'),
    );
  });

  testWidgets('events layout adapts to narrow screens and enlarged text', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await _pumpWclaApp(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bottom-tab-2')));
    await tester.pumpAndSettle();

    expect(find.byType(EventsScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('bottom tabs preserve their own navigation stacks', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();

    expect(find.byType(MoreScreen), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('more-gallery')));
    await tester.pumpAndSettle();
    expect(find.byType(GalleryScreen), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('bottom-tab-3')));
    await tester.pumpAndSettle();
    expect(find.byType(ToursScreen), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();
    expect(find.byType(GalleryScreen), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();
    expect(find.byType(MoreScreen), findsOneWidget);
    expect(find.byType(GalleryScreen), findsNothing);
  });

  testWidgets('gallery categories open a swipeable image viewer', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-4')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('more-gallery')));
    await tester.pumpAndSettle();
    expect(find.byType(GalleryScreen), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('gallery-category-conservation')),
    );
    await tester.pumpAndSettle();
    expect(find.byType(GalleryCategoryScreen), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('gallery-photo-conservation-0')),
    );
    await tester.pumpAndSettle();
    expect(find.byType(GalleryImageViewerScreen), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tester.tap(find.byTooltip('Zoom in'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Reset zoom'), findsOneWidget);
    await tester.tap(find.byTooltip('Reset zoom'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Zoom in'), findsOneWidget);

    final viewer = find.byKey(const ValueKey('gallery-viewer-conservation'));
    await tester.fling(viewer, const Offset(-500, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('2 / 4'), findsOneWidget);
    expect(find.text('Wazir Khan Mosque conservation'), findsOneWidget);
  });

  testWidgets('heritage slider pauses while a different tab is active', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);
    await tester.tap(find.byKey(const ValueKey('bottom-tab-3')));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));

    await tester.tap(find.byKey(const ValueKey('bottom-tab-0')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('active-heritage-slide-0')),
      findsOneWidget,
    );
  });

  testWidgets('heritage slider supports manual swiping and dot navigation', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    final slider = find.byKey(const ValueKey('heritage-slider'));
    await tester.fling(slider, const Offset(-600, 0), 1200);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('active-heritage-slide-1')),
      findsOneWidget,
    );

    final firstSlideDot = find.byKey(const ValueKey('heritage-slide-dot-0'));
    await tester.tap(firstSlideDot);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('active-heritage-slide-0')),
      findsOneWidget,
    );
  });

  testWidgets('heritage slider advances automatically after four seconds', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 500));

    expect(
      find.byKey(const ValueKey('active-heritage-slide-1')),
      findsOneWidget,
    );
  });

  testWidgets('heritage slider pauses while the app is inactive', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump(const Duration(seconds: 8));
    expect(
      find.byKey(const ValueKey('active-heritage-slide-0')),
      findsOneWidget,
    );

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      find.byKey(const ValueKey('active-heritage-slide-1')),
      findsOneWidget,
    );
  });

  testWidgets('Explore Now opens the heritage explore screen', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    await tester.tap(find.text('Explore Now'));
    await tester.pumpAndSettle();

    expect(find.byType(HeritageExploreScreen), findsOneWidget);
    expect(find.text('The heart of old Lahore'), findsOneWidget);
    expect(find.text('HISTORICAL OVERVIEW'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('heritage-category-gates')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('heritage-category-royal-trail')),
      findsOneWidget,
    );
  });

  testWidgets('heritage category and listing cards open relevant screens', (
    WidgetTester tester,
  ) async {
    final useWebViewFlags = <Object?>[];
    final urls = _captureUrlLaunches(useWebViewFlags: useWebViewFlags);
    await _pumpWclaApp(tester);
    await tester.tap(find.text('Explore Now'));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView).last, const Offset(0, -700));
    await tester.pumpAndSettle();
    final gatesCard = find.byKey(const ValueKey('heritage-category-gates'));
    await tester.tap(gatesCard);
    await tester.pumpAndSettle();
    expect(find.byType(HeritageCategoryScreen), findsOneWidget);
    expect(find.text('Historical Gates'), findsOneWidget);
    expect(find.text('13 places to discover'), findsOneWidget);
    final gates = heritageCategories.singleWhere(
      (category) => category.id == 'gates',
    );
    expect(gates.places, hasLength(13));
    expect(
      gates.places.map((place) => place.id),
      containsAll([
        'bhatti-gate',
        'roshnai-gate',
        'lohri-gate',
        'delhi-gate',
        'sheranwala-gate',
        'kashmiri-gate',
        'akbari-gate',
        'mochi-gate',
        'shah-alam-gate',
        'masti-gate',
        'zakki-gate',
        'taxali-gate',
        'mori-darwaza',
      ]),
    );

    await tester.tap(
      find.byKey(const ValueKey('open-official-heritage-gates')),
    );
    await tester.pumpAndSettle();
    expect(urls, contains('https://walledcitylahore.gop.pk/gates/'));
    expect(useWebViewFlags, contains(true));
    await _popMaterialRoute(tester);

    final roshnaiGate = find.byKey(
      const ValueKey('heritage-place-roshnai-gate'),
    );
    await tester.scrollUntilVisible(
      roshnaiGate,
      200,
      scrollable: find.descendant(
        of: find.byType(HeritageCategoryScreen),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(roshnaiGate);
    await tester.pumpAndSettle();
    expect(find.byType(HeritagePlaceDetailsScreen), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('The Gate of Lights'), findsOneWidget);
  });

  testWidgets('slider image still opens its heritage details screen', (
    WidgetTester tester,
  ) async {
    await _pumpWclaApp(tester);

    final slider = find.byKey(const ValueKey('heritage-slider'));
    await tester.tapAt(tester.getTopLeft(slider) + const Offset(20, 20));
    await tester.pumpAndSettle();

    expect(find.byType(HeritageDetailsScreen), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.textContaining('UNESCO World Heritage Site'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('active-heritage-slide-0')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('heritage-slide-dot-1')));
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getTopLeft(slider) + const Offset(20, 20));
    await tester.pumpAndSettle();
    expect(find.byType(HeritageDetailsScreen), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('Shalimar Garden'), findsOneWidget);
  });
}
