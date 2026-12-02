import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class VirtualToursScreen extends StatelessWidget {
  const VirtualToursScreen({super.key});

  static final _royalTrailUrl = Uri.parse(
    'https://virtual-tour.walledcitylahore.gop.pk/',
  );

  Future<void> _openRoyalTrail(BuildContext context) async {
    try {
      final opened = await launchInAppBrowser(context, _royalTrailUrl);
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'virtualTours.openError',
                fallback: 'Could not open the official virtual tour.',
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
                'virtualTours.openError',
                fallback: 'Could not open the official virtual tour.',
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
          context.tr('virtualTours.title', fallback: 'Virtual Tours'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: AspectRatio(
              aspectRatio: 1.5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  WclaAssetImage(
                    'assets/heritage/royal-trail.jpg',
                    fit: BoxFit.cover,
                    semanticLabel: context.tr(
                      'virtualTours.royalTrail',
                      fallback: 'Royal Trail',
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xD9000000)],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 18,
                    child: Text(
                      context.tr(
                        'virtualTours.royalTrail',
                        fallback: 'Royal Trail',
                      ),
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'serif',
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            context.tr(
              'virtualTours.description',
              fallback:
                  'Explore the Royal Trail through an interactive 360° heritage experience.',
            ),
            style: TextStyle(
              color: Color(0xFF5D4B40),
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 17),
          FilledButton.icon(
            key: const ValueKey('open-royal-trail-virtual-tour'),
            onPressed: () => _openRoyalTrail(context),
            icon: const Icon(Icons.view_in_ar_outlined),
            label: Text(
              context.tr(
                'virtualTours.openRoyalTrail',
                fallback: 'Explore the Royal Trail',
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.brown,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.tr(
              'virtualTours.source',
              fallback:
                  'An interactive Royal Trail experience curated for this guide.',
            ),
            style: TextStyle(
              color: Color(0xFF88776B),
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
