import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class VirtualToursScreen extends StatelessWidget {
  const VirtualToursScreen({super.key});

  Future<void> _openTour(
    BuildContext context,
    Map<String, dynamic> tour,
  ) async {
    try {
      final url = tour['url'] as String?;
      if (url == null || url.isEmpty) return;
      final opened = await launchInAppBrowser(context, Uri.parse(url));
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
    final tours = AppContentScope.of(context).records('virtual_tours');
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
          for (final tour in tours) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: AspectRatio(
                aspectRatio: 1.5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    WclaAssetImage(
                      tour['image'] as String? ??
                          'assets/heritage/royal-trail.jpg',
                      fit: BoxFit.cover,
                      semanticLabel: tour['title'] as String?,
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
                        tour['title'] as String? ?? '',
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
              tour['description'] as String? ?? '',
              style: const TextStyle(
                color: Color(0xFF5D4B40),
                fontSize: 15,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 17),
            FilledButton.icon(
              key: ValueKey('open-${tour['id']}-virtual-tour'),
              onPressed: () => _openTour(context, tour),
              icon: const Icon(Icons.view_in_ar_outlined),
              label: Text('Explore ${tour['title'] ?? 'virtual tour'}'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.brown,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (tours.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  context.tr(
                    'virtualTours.empty',
                    fallback: 'No virtual tours are available right now.',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
