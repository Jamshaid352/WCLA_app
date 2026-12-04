import 'package:flutter/material.dart';

import '../models/gallery_category.dart';
import '../theme/app_colors.dart';
import '../widgets/wcla_asset_image.dart';
import 'gallery_image_viewer_screen.dart';

class GalleryCategoryScreen extends StatelessWidget {
  const GalleryCategoryScreen({required this.category, super.key});

  final GalleryCategory category;

  void _openImage(BuildContext context, int index) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder:
            (_) => GalleryImageViewerScreen(
              category: category,
              initialIndex: index,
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
        title: Text(category.title),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 13),
            child: Text(
              category.description,
              style: const TextStyle(
                color: Color(0xFF66544A),
                fontSize: 14,
                height: 1.45,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              key: ValueKey('gallery-grid-${category.id}'),
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 22),
              itemCount: category.photos.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.sizeOf(context).width >= 900 ? 4 : 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio:
                    .9 /
                    MediaQuery.textScalerOf(context).scale(1).clamp(1, 1.4),
              ),
              itemBuilder: (context, index) {
                final photo = category.photos[index];
                return Material(
                  color: AppColors.brown,
                  borderRadius: BorderRadius.circular(15),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    key: ValueKey('gallery-photo-${category.id}-$index'),
                    onTap: () => _openImage(context, index),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Hero(
                          tag: 'gallery-${category.id}-$index',
                          child: WclaAssetImage(
                            photo.asset,
                            fit: BoxFit.cover,
                            semanticLabel: photo.caption,
                          ),
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Color(0xC9000000)],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 10,
                          right: 10,
                          bottom: 10,
                          child: Text(
                            photo.caption,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              shadows: [
                                Shadow(color: Colors.black87, blurRadius: 4),
                              ],
                            ),
                          ),
                        ),
                        const Positioned(
                          top: 8,
                          right: 8,
                          child: Icon(
                            Icons.zoom_in_rounded,
                            color: Colors.white,
                            shadows: [
                              Shadow(color: Colors.black87, blurRadius: 4),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
            child: Text(
              'Photographs: Punjab Walled Cities & Heritage Areas Authority.',
              style: TextStyle(
                color: AppColors.ink.withValues(alpha: .6),
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
