import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import 'shoot_rates_screen.dart';

class ShopBookingsScreen extends StatelessWidget {
  const ShopBookingsScreen({super.key});

  static const _options = <_ShopOption>[
    _ShopOption(
      id: 'shop',
      titleKey: 'shop.onlineStore',
      titleFallback: 'Official WCLA Shop',
      descriptionKey: 'shop.onlineStoreDescription',
      descriptionFallback:
          'Browse current products and options from WCLA. Prices and availability are maintained on the official store.',
      path: '/shop/',
      icon: Icons.storefront_outlined,
    ),
    _ShopOption(
      id: 'tours',
      titleKey: 'shop.tours',
      titleFallback: 'Heritage Tour Bookings',
      descriptionKey: 'shop.toursDescription',
      descriptionFallback:
          'View WCLA tours and follow the official booking links for current details.',
      path: '/book-tours/',
      icon: Icons.directions_walk_outlined,
    ),
    _ShopOption(
      id: 'shoot-rates',
      titleKey: 'shop.shootRates',
      titleFallback: 'Shoot & Event Rates',
      descriptionKey: 'shop.shootRatesDescription',
      descriptionFallback:
          'Browse published rates and open official booking pages for current details.',
      path: '/shoot-rates/',
      icon: Icons.camera_alt_outlined,
    ),
    _ShopOption(
      id: 'events',
      titleKey: 'shop.eventsCalendar',
      titleFallback: 'Official Events Calendar',
      descriptionKey: 'shop.eventsCalendarDescription',
      descriptionFallback:
          'Check the official calendar for current event dates and announcements.',
      path: '/events/',
      icon: Icons.event_outlined,
    ),
  ];

  Future<void> _openOfficialPage(BuildContext context, String path) async {
    final uri = Uri.https('walledcitylahore.gop.pk', path);
    try {
      final opened = await launchInAppBrowser(context, uri);
      if (!opened && context.mounted) _showError(context);
    } catch (error) {
      if (context.mounted) _showError(context);
    }
  }

  void _openShootRates(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const ShootRatesScreen()));
  }

  void _showError(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'shop.openError',
              fallback: 'Could not open the official WCLA page.',
            ),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('shop.title', fallback: 'Shop & Bookings')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          Text(
            context.tr(
              'shop.description',
              fallback:
                  'Open WCLA’s official store and booking pages. Shoot rates are shown in the app; confirm current products and availability on the official website. No purchase or booking is completed in this app.',
            ),
            style: const TextStyle(
              color: AppColors.body,
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          for (final option in _options) ...[
            Card(
              margin: EdgeInsets.zero,
              color: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: AppColors.border),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceTint,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(option.icon, color: AppColors.copper),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr(
                                  option.titleKey,
                                  fallback: option.titleFallback,
                                ),
                                style: const TextStyle(
                                  color: AppColors.ink,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                context.tr(
                                  option.descriptionKey,
                                  fallback: option.descriptionFallback,
                                ),
                                style: const TextStyle(
                                  color: AppColors.mutedText,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: OutlinedButton.icon(
                        key: ValueKey('shop-open-${option.id}'),
                        onPressed:
                            option.id == 'shoot-rates'
                                ? () => _openShootRates(context)
                                : () => _openOfficialPage(context, option.path),
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: Text(
                          context.tr(
                            'shop.openOfficialPage',
                            fallback: 'See more',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 11),
          ],
        ],
      ),
    );
  }
}

class _ShopOption {
  const _ShopOption({
    required this.id,
    required this.titleKey,
    required this.titleFallback,
    required this.descriptionKey,
    required this.descriptionFallback,
    required this.path,
    required this.icon,
  });

  final String id;
  final String titleKey;
  final String titleFallback;
  final String descriptionKey;
  final String descriptionFallback;
  final String path;
  final IconData icon;
}
