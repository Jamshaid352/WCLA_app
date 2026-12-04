import 'package:flutter/material.dart';

import 'wcla_asset_image.dart';

class HeritageImage extends StatelessWidget {
  const HeritageImage({
    required this.imageAsset,
    required this.semanticLabel,
    this.fit = BoxFit.cover,
    super.key,
  });

  final String imageAsset;
  final String semanticLabel;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return WclaAssetImage(imageAsset, fit: fit, semanticLabel: semanticLabel);
  }
}
