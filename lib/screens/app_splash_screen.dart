import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/wcla_asset_image.dart';

class AppSplashScreen extends StatelessWidget {
  const AppSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 56).clamp(0, 2000),
                ),
                child: Center(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: .96, end: 1),
                    duration: const Duration(milliseconds: 480),
                    curve: Curves.easeOutCubic,
                    builder:
                        (context, scale, child) =>
                            Transform.scale(scale: scale, child: child),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'PRESERVING OUR HERITAGE',
                          textAlign: TextAlign.center,
                          softWrap: true,
                          maxLines: 2,
                          style: TextStyle(
                            color: AppColors.copper,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          width: 154,
                          height: 154,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(26),
                            border: Border.all(color: AppColors.border),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.brown.withValues(alpha: .1),
                                blurRadius: 28,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: const WclaAssetImage(
                              'assets/wcla-logo.jpeg',
                              fit: BoxFit.contain,
                              semanticLabel:
                                  'Walled City of Lahore Authority logo',
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          'Walled City of Lahore',
                          textAlign: TextAlign.center,
                          style: Theme.of(
                            context,
                          ).textTheme.headlineSmall?.copyWith(
                            color: AppColors.ink,
                            fontFamily: 'serif',
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Punjab Walled Cities &\nHeritage Areas Authority',
                          textAlign: TextAlign.center,
                          softWrap: true,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(
                            color: AppColors.secondaryText,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Semantics(
                          label: 'Loading WCLA',
                          child: SizedBox(
                            width: 78,
                            height: 4,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: const LinearProgressIndicator(
                                color: AppColors.copper,
                                backgroundColor: AppColors.border,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
