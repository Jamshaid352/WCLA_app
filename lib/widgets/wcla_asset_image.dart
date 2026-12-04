import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';

class WclaAssetImage extends StatelessWidget {
  const WclaAssetImage(
    this.asset, {
    required this.fit,
    this.semanticLabel,
    this.alignment = Alignment.center,
    this.width,
    this.height,
    super.key,
  });

  final String asset;
  final BoxFit fit;
  final String? semanticLabel;
  final AlignmentGeometry alignment;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(asset);
    final ImageProvider<Object> imageProvider =
        uri != null &&
                (uri.scheme == 'https' || uri.scheme == 'http') &&
                uri.host.isNotEmpty
            ? NetworkImage(asset)
            : AssetImage(asset);
    return Image(
      image: imageProvider,
      fit: fit,
      alignment: alignment,
      width: width,
      height: height,
      semanticLabel: semanticLabel,
      gaplessPlayback: true,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) return child;
        return ColoredBox(
          color: AppColors.surfaceTint,
          child: Center(
            child: SizedBox(
              width: 22,
              height: 22,
              child: TickerMode(
                enabled: false,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.copper,
                  semanticsLabel: context.tr(
                    'common.loading',
                    fallback: 'Loading image',
                  ),
                ),
              ),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return ColoredBox(
          color: AppColors.surfaceTint,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.image_not_supported_outlined,
                    color: AppColors.copper,
                    size: 30,
                  ),
                  if (semanticLabel != null) ...[
                    const SizedBox(height: 5),
                    Text(
                      semanticLabel!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.mutedText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
