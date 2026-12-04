import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';

enum _RateCategory { bridal, commercial, nonCommercial }

class _ShootRate {
  const _ShootRate({
    required this.name,
    required this.category,
    required this.price,
    required this.details,
    required this.productSlug,
  });

  final String name;
  final _RateCategory category;
  final String price;
  final String details;
  final String productSlug;

  factory _ShootRate.fromJson(Map<String, dynamic> json) {
    final categoryName = json['category'] as String?;
    final category = _RateCategory.values.firstWhere(
      (value) => value.name == categoryName,
      orElse: () => throw FormatException(
        'Unknown shoot-rate category: $categoryName',
      ),
    );
    return _ShootRate(
      name: json['name'] as String? ?? json['title'] as String,
      category: category,
      price: json['price'] as String,
      details: json['details'] as String,
      productSlug: json['productSlug'] as String? ?? json['id'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': productSlug,
    'title': name,
    'name': name,
    'category': category.name,
    'price': price,
    'details': details,
    'productSlug': productSlug,
  };

  Uri get bookingUri =>
      Uri.https('walledcitylahore.gop.pk', '/product/$productSlug/');
}

class ShootRatesScreen extends StatefulWidget {
  const ShootRatesScreen({super.key});

  static List<Map<String, dynamic>> get bundledRecords =>
      _ShootRatesScreenState._rates
          .map((rate) => rate.toJson())
          .toList(growable: false);

  @override
  State<ShootRatesScreen> createState() => _ShootRatesScreenState();
}

class _ShootRatesScreenState extends State<ShootRatesScreen> {
  static const _rates = <_ShootRate>[
    _ShootRate(
      name: 'Inside Lahore Fort',
      category: _RateCategory.bridal,
      price: 'Rs. 25,000 / day',
      details: 'Still photography · Day: Rs. 25,000 · Evening: Rs. 50,000',
      productSlug: 'inside-lahore-fort-bridal',
    ),
    _ShootRate(
      name: 'Hazori Bagh',
      category: _RateCategory.bridal,
      price: 'Rs. 25,000 / day',
      details: 'Still photography · Day: Rs. 25,000 · Evening: Rs. 50,000',
      productSlug: 'hazori-bagh-bridal',
    ),
    _ShootRate(
      name: 'Shalimar Garden',
      category: _RateCategory.bridal,
      price: 'Rs. 30,000 / day',
      details: 'Still photography · Day: Rs. 30,000 · Evening: Rs. 50,000',
      productSlug: 'shlimar-garden-bridal',
    ),
    _ShootRate(
      name: 'Deewan e Khaas',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'deewan-e-khaas-commercial',
    ),
    _ShootRate(
      name: 'Jahangir’s Quadrangle',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'jahangirs-quadrangle-commercial',
    ),
    _ShootRate(
      name: 'Shah Jahan’s Quadrangle',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'shah-jahans-quadrangle-commercial',
    ),
    _ShootRate(
      name: 'Royal Kitchens',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'royal-kitchens-commercial',
    ),
    _ShootRate(
      name: 'Huzoori Bagh',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'huzoori-bagh-commercial',
    ),
    _ShootRate(
      name: 'Ath Dara',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'ath-dara-commercial',
    ),
    _ShootRate(
      name: 'Alamgiri Gate & Loh Mandir',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'alamgiri-gate-loh-mandir-commercial',
    ),
    _ShootRate(
      name: 'Hathi Pair',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'hathi-pair-commercial',
    ),
    _ShootRate(
      name: 'British Jail (Selfie Point)',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'british-jail-selfie-point-commercial',
    ),
    _ShootRate(
      name: 'Deewan e Aam',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'deewan-e-aam-commercial',
    ),
    _ShootRate(
      name: 'Makatib Khana',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'makatib-khana-commercial',
    ),
    _ShootRate(
      name: 'Barood Khana',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'barood-khana-commercial',
    ),
    _ShootRate(
      name: 'Paen Bagh',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'paeen-bagh-commercial',
    ),
    _ShootRate(
      name: 'Lawns in front of Deewane-e-Aam',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'lawns-in-front-of-deewane-e-aam-commercial',
    ),
    _ShootRate(
      name: 'Picture Wall',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'picture-wall-commercial',
    ),
    _ShootRate(
      name: 'Akbari Hammam',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–25,000',
      productSlug: 'akbari-hammam-commercial',
    ),
    _ShootRate(
      name: 'Royal Trail',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–30,000',
      productSlug: 'royal-trail-commercial',
    ),
    _ShootRate(
      name: 'Sabeel Wali Gali',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–30,000',
      productSlug: 'sabeel-wali-gali-commercial',
    ),
    _ShootRate(
      name: 'Gali Surjan Singh',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–30,000',
      productSlug: 'gali-surjan-singh-commercial',
    ),
    _ShootRate(
      name: 'Delhi Gate',
      category: _RateCategory.commercial,
      price: 'Rs. 100,000 / day',
      details:
          'Still photography: Rs. 100,000 · Videography: Rs. 300,000 · Refundable security: Rs. 15,000–20,000',
      productSlug: 'delhi-gate-commercial',
    ),
    _ShootRate(
      name: 'Deewan e Khaas',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 50,000',
      productSlug: 'deewan-e-khaas-non-commercial',
    ),
    _ShootRate(
      name: 'Jahangir’s Quadrangle',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 50,000',
      productSlug: 'jahangirs-quadrangle-non-commercial',
    ),
    _ShootRate(
      name: 'Shah Jahan’s Quadrangle',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 50,000',
      productSlug: 'shah-jahans-quadrangle-non-commercial',
    ),
    _ShootRate(
      name: 'Royal Kitchens',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 50,000',
      productSlug: 'royal-kitchens-non-commercial',
    ),
    _ShootRate(
      name: 'Deewan e Aam',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 50,000',
      productSlug: 'deewan-e-aam-non-commercial',
    ),
    _ShootRate(
      name: 'Makatib Khana',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 100,000',
      productSlug: 'makatib-khana-non-commercial',
    ),
    _ShootRate(
      name: 'Barood Khana',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 100,000',
      productSlug: 'barood-khana-non-commercial',
    ),
    _ShootRate(
      name: 'Paen Bagh',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 100,000',
      productSlug: 'paen-bagh-non-commercial',
    ),
    _ShootRate(
      name: 'Lawns in front of Deewane-e-Aam',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000',
      productSlug: 'lawns-in-front-of-deewane-e-aam-non-commercial',
    ),
    _ShootRate(
      name: 'Picture Wall',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000',
      productSlug: 'picture-wall-non-commercial',
    ),
    _ShootRate(
      name: 'Huzoori Bagh',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography: Rs. 25,000 · Videography: Rs. 50,000',
      productSlug: 'huzoori-bagh-non-commercial',
    ),
    _ShootRate(
      name: 'Royal Trail',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography',
      productSlug: 'royal-trail-non-commercial',
    ),
    _ShootRate(
      name: 'Sabeel Wali Gali',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography',
      productSlug: 'sabeel-wali-gali-non-commercial',
    ),
    _ShootRate(
      name: 'Gali Surjan Singh',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography',
      productSlug: 'gali-surjan-singh-non-commercial',
    ),
    _ShootRate(
      name: 'Delhi Gate',
      category: _RateCategory.nonCommercial,
      price: 'Rs. 25,000 / day',
      details: 'Still photography',
      productSlug: 'delhi-gate-non-commercial',
    ),
  ];

  _RateCategory _selectedCategory = _RateCategory.bridal;

  Future<void> _openRate(_ShootRate rate) async {
    try {
      await launchInAppBrowser(context, rate.bookingUri, title: rate.name);
    } catch (error) {
      if (mounted) _showOpenError();
    }
  }

  Future<void> _openOfficialRates() async {
    try {
      await launchInAppBrowser(
        context,
        Uri.https('walledcitylahore.gop.pk', '/shoot-rates/'),
        title: 'Official Shoot Rates',
      );
    } catch (error) {
      if (mounted) _showOpenError();
    }
  }

  void _showOpenError() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'shootRates.openError',
              fallback: 'Could not open the official WCLA page.',
            ),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppContentScope.of(context);
    final remoteRates = store.records('shoot_rates');
    final rates =
        !store.hasRemoteCollection('shoot_rates')
            ? _rates
            : remoteRates.map(_ShootRate.fromJson).toList();
    final visibleRates =
        rates.where((rate) => rate.category == _selectedCategory).toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(
          context.tr('shootRates.title', fallback: 'Shoot & Event Rates'),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(17, 10, 17, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.tr(
                    'shootRates.description',
                    fallback:
                        'Browse the published rates for bridal, commercial and non-commercial shoots at WCLA locations.',
                  ),
                  style: const TextStyle(
                    color: AppColors.body,
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  context.tr(
                    'shootRates.notice',
                    fallback:
                        'Rates and availability can change. Confirm the current details with WCLA before booking.',
                  ),
                  style: const TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final category in _RateCategory.values)
                      ChoiceChip(
                        key: ValueKey('shoot-rate-category-${category.name}'),
                        label: Text(_categoryLabel(context, category)),
                        selected: _selectedCategory == category,
                        onSelected:
                            (_) => setState(() => _selectedCategory = category),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(17, 7, 17, 20),
              itemCount: visibleRates.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final rate = visibleRates[index];
                return Card(
                  key: ValueKey('shoot-rate-${rate.productSlug}'),
                  margin: EdgeInsets.zero,
                  color: AppColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(15, 13, 12, 9),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rate.name,
                          style: const TextStyle(
                            color: AppColors.ink,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          rate.price,
                          style: const TextStyle(
                            color: AppColors.copper,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          rate.details,
                          style: const TextStyle(
                            color: AppColors.body,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: TextButton.icon(
                            key: ValueKey(
                              'shoot-rate-book-${rate.productSlug}',
                            ),
                            onPressed: () => _openRate(rate),
                            icon: const Icon(Icons.open_in_new, size: 17),
                            label: Text(
                              context.tr(
                                'shootRates.bookNow',
                                fallback: 'View official booking',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(17, 4, 17, 10),
              child: OutlinedButton.icon(
                key: const ValueKey('shoot-rates-official-page'),
                onPressed: _openOfficialRates,
                icon: const Icon(Icons.open_in_new, size: 17),
                label: Text(
                  context.tr(
                    'shootRates.allOfficialRates',
                    fallback: 'View all official rates',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _categoryLabel(
    BuildContext context,
    _RateCategory category,
  ) => switch (category) {
    _RateCategory.bridal => context.tr('shootRates.bridal', fallback: 'Bridal'),
    _RateCategory.commercial => context.tr(
      'shootRates.commercial',
      fallback: 'Commercial',
    ),
    _RateCategory.nonCommercial => context.tr(
      'shootRates.nonCommercial',
      fallback: 'Non-commercial',
    ),
  };
}
