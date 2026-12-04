import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/gallery_category.dart';
import '../theme/app_colors.dart';
import '../widgets/wcla_asset_image.dart';

class GalleryImageViewerScreen extends StatefulWidget {
  const GalleryImageViewerScreen({
    required this.category,
    required this.initialIndex,
    super.key,
  });

  final GalleryCategory category;
  final int initialIndex;

  @override
  State<GalleryImageViewerScreen> createState() =>
      _GalleryImageViewerScreenState();
}

class _GalleryImageViewerScreenState extends State<GalleryImageViewerScreen> {
  late final PageController _pageController;
  final _transformationController = TransformationController();
  late int _currentIndex;
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  void _toggleZoom() {
    setState(() {
      _isZoomed = !_isZoomed;
      _transformationController.value =
          _isZoomed ? Matrix4.diagonal3Values(2, 2, 1) : Matrix4.identity();
    });
  }

  void _showPhoto(int index) {
    _transformationController.value = Matrix4.identity();
    setState(() {
      _currentIndex = index;
      _isZoomed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final photo = widget.category.photos[_currentIndex];
    return Scaffold(
      backgroundColor: const Color(0xFF120B08),
      appBar: AppBar(
        backgroundColor: const Color(0xFF120B08),
        foregroundColor: Colors.white,
        title: Text(widget.category.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_currentIndex + 1} / ${widget.category.photos.length}',
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              key: ValueKey('gallery-viewer-${widget.category.id}'),
              controller: _pageController,
              itemCount: widget.category.photos.length,
              onPageChanged: _showPhoto,
              itemBuilder: (context, index) {
                final item = widget.category.photos[index];
                return Center(
                  child: Hero(
                    tag: 'gallery-${widget.category.id}-$index',
                    child: InteractiveViewer(
                      transformationController: _transformationController,
                      key: ValueKey(
                        'gallery-zoom-${widget.category.id}-$index',
                      ),
                      minScale: 1,
                      maxScale: 4,
                      child: WclaAssetImage(
                        item.asset,
                        fit: BoxFit.contain,
                        semanticLabel: item.caption,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        photo.caption,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip:
                        _isZoomed
                            ? context.tr(
                              'gallery.resetZoom',
                              fallback: 'Reset zoom',
                            )
                            : context.tr('gallery.zoom', fallback: 'Zoom in'),
                    onPressed: _toggleZoom,
                    color: AppColors.gold,
                    icon: Icon(
                      _isZoomed
                          ? Icons.zoom_out_map_rounded
                          : Icons.zoom_in_rounded,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
