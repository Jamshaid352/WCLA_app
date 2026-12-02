class GalleryPhoto {
  const GalleryPhoto({required this.asset, required this.caption});

  final String asset;
  final String caption;
}

class GalleryCategory {
  const GalleryCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.sourceUrl,
    required this.photos,
  });

  final String id;
  final String title;
  final String description;
  final String sourceUrl;
  final List<GalleryPhoto> photos;

  String get coverAsset => photos.first.asset;
}
