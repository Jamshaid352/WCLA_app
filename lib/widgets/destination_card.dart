import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/historical_place.dart';
import '../theme/app_colors.dart';
import 'wcla_asset_image.dart';

class DestinationCard extends StatelessWidget {
  const DestinationCard({
    required this.destination,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
    super.key,
  });

  final HistoricalPlace destination;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final aspectRatio =
        (1.08 - ((textScale - 1) * .18).clamp(0, .25)).toDouble();
    final title = AppLocalizations.of(
      context,
    ).content('place', destination.id, 'title', destination.title);
    final location = AppLocalizations.of(
      context,
    ).content('place', destination.id, 'location', destination.location);
    return ClipRRect(
      key: ValueKey('destination-card-${destination.id}'),
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: AppColors.brown,
        child: InkWell(
          onTap: onTap,
          child: AspectRatio(
            aspectRatio: aspectRatio,
            child: Stack(
              fit: StackFit.expand,
              children: [
                WclaAssetImage(
                  destination.displayImages.first,
                  fit: BoxFit.cover,
                  semanticLabel: title,
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xE6000000)],
                      stops: [.38, 1],
                    ),
                  ),
                ),
                Positioned(
                  top: 7,
                  right: 7,
                  child: IconButton(
                    onPressed: onFavorite,
                    tooltip:
                        isFavorite
                            ? context.tr(
                              'common.removeSaved',
                              fallback: 'Remove from saved places',
                            )
                            : context.tr(
                              'common.savePlace',
                              fallback: 'Save place',
                            ),
                    constraints: const BoxConstraints.tightFor(
                      width: 48,
                      height: 48,
                    ),
                    padding: EdgeInsets.zero,
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      transitionBuilder:
                          (child, animation) =>
                              ScaleTransition(scale: animation, child: child),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        key: ValueKey(isFavorite),
                        color:
                            isFavorite ? const Color(0xFFFF7878) : Colors.white,
                        size: 27,
                        shadows: const [
                          Shadow(color: Colors.black54, blurRadius: 6),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 13,
                  right: 10,
                  bottom: 13,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: 'serif',
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: AppColors.gold,
                                  size: 15,
                                ),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    location,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 5),
                      Container(
                        width: 42,
                        height: 42,
                        decoration: const BoxDecoration(
                          color: AppColors.gold,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.ink,
                          size: 26,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
