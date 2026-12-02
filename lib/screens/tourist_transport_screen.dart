import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class _TransportOption {
  const _TransportOption({
    required this.id,
    required this.title,
    required this.image,
    required this.duration,
    required this.capacity,
    required this.startPoint,
    required this.listedPrice,
    required this.url,
  });

  final String id;
  final String title;
  final String image;
  final String duration;
  final String capacity;
  final String startPoint;
  final String listedPrice;
  final String url;
}

class TouristTransportScreen extends StatelessWidget {
  const TouristTransportScreen({super.key});

  static const _options = [
    _TransportOption(
      id: 'coaster',
      title: 'Coaster',
      image: 'assets/transport/coaster.jpg',
      duration: '3 hours',
      capacity: '22 seats + 4 folding seats',
      startPoint: 'PWCA Head Office',
      listedPrice: 'Rs. 25,000',
      url: 'https://walledcitylahore.gop.pk/tourist-transport/coaster/',
    ),
    _TransportOption(
      id: 'hiace',
      title: 'Hiace',
      image: 'assets/transport/hiace.png',
      duration: '3 hours',
      capacity: '16 seats',
      startPoint: 'PWCA Head Office',
      listedPrice: 'Rs. 15,000',
      url: 'https://walledcitylahore.gop.pk/tourist-transport/hiace/',
    ),
    _TransportOption(
      id: 'rickshaw',
      title: 'Rickshaw',
      image: 'assets/transport/rickshaw.jpg',
      duration: '1–2 hours',
      capacity: '6 seats',
      startPoint: 'PHA & Delhi Gate',
      listedPrice: 'Rs. 2,000',
      url: 'https://walledcitylahore.gop.pk/tourist-transport/rikshaw/',
    ),
  ];

  Future<void> _openOfficialDetails(
    BuildContext context,
    _TransportOption option,
  ) async {
    try {
      final opened = await launchInAppBrowser(context, Uri.parse(option.url));
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'transport.openError',
                fallback: 'Could not open the official transport details.',
              ),
            ),
          ),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'transport.openError',
                fallback: 'Could not open the official transport details.',
              ),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(
          context.tr('transport.title', fallback: 'Tourist Transport'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(17, 10, 17, 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(3, 0, 3, 14),
            child: Text(
              context.tr(
                'transport.description',
                fallback:
                    'Transport options and listed rates from the official WCLA website. Confirm current rates and booking availability with WCLA before arranging a trip.',
              ),
              style: const TextStyle(
                color: Color(0xFF66544A),
                fontSize: 14,
                height: 1.45,
              ),
            ),
          ),
          for (final option in _options) ...[
            Card(
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              color: const Color(0xFFFFFCF8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
                side: const BorderSide(color: Color(0xFFEEDFCF)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 165,
                    child: WclaAssetImage(
                      option.image,
                      fit: BoxFit.cover,
                      semanticLabel: option.title,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 13, 15, 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          option.title,
                          style: const TextStyle(
                            color: AppColors.ink,
                            fontFamily: 'serif',
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 9),
                        Text(
                          '${context.tr('transport.duration', fallback: 'Duration')}: ${option.duration}  •  '
                          '${context.tr('transport.capacity', fallback: 'Capacity')}: ${option.capacity}\n'
                          '${context.tr('transport.startingPoint', fallback: 'Starting point')}: ${option.startPoint}\n'
                          '${context.tr('transport.listedPrice', fallback: 'Listed price')}: ${option.listedPrice}',
                          style: const TextStyle(
                            color: Color(0xFF5D4B40),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            key: ValueKey('transport-details-${option.id}'),
                            onPressed:
                                () => _openOfficialDetails(context, option),
                            icon: const Icon(Icons.open_in_new, size: 17),
                            label: Text(
                              context.tr(
                                'transport.details',
                                fallback: 'See more',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
