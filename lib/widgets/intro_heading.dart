import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import 'wcla_asset_image.dart';

class IntroHeading extends StatelessWidget {
  const IntroHeading({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final narrow = width < 380;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: narrow ? 16 : 22),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(child: _Rule()),
              Expanded(
                flex: 7,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    key: const ValueKey('home-heritage-tagline'),
                    context.tr(
                      'home.eyebrow',
                      fallback: 'PRESERVING OUR HERITAGE',
                    ),
                    softWrap: true,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: TextStyle(
                      color: AppColors.copper,
                      fontSize: narrow ? 10.5 : 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: narrow ? 0.4 : 1.0,
                      height: 1.25,
                    ),
                  ),
                ),
              ),
              const Expanded(child: _Rule()),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            context.tr(
              'home.discover',
              fallback: 'Discover the Walled City of Lahore',
            ),
            textAlign: TextAlign.center,
            softWrap: true,
            style: TextStyle(
              color: AppColors.ink,
              fontFamily: 'serif',
              fontSize: narrow ? 22 : 27,
              height: 1.12,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 11),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(width: 54, child: _Rule()),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 7),
                child: SizedBox(
                  key: ValueKey('home-wcla-brand-mark'),
                  width: 20,
                  height: 22,
                  child: WclaAssetImage(
                    'assets/wcla-logo.jpeg',
                    fit: BoxFit.contain,
                    semanticLabel: 'Walled City of Lahore Authority logo',
                  ),
                ),
              ),
              const SizedBox(width: 54, child: _Rule()),
            ],
          ),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule();

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: const Color(0xFFB86A37));
  }
}
