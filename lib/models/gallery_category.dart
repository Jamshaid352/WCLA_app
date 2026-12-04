class GalleryPhoto {
  const GalleryPhoto({required this.asset, required this.caption});

  final String asset;
  final String caption;

  factory GalleryPhoto.fromJson(Map<String, dynamic> json) => GalleryPhoto(
    asset: json['asset'] as String,
    caption: json['caption'] as String,
  );

  Map<String, dynamic> toJson() => {'asset': asset, 'caption': caption};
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

  String get coverAsset => photos.isEmpty ? '' : photos.first.asset;

  factory GalleryCategory.fromJson(Map<String, dynamic> json) =>
      GalleryCategory(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        sourceUrl: json['sourceUrl'] as String,
        photos:
            (json['photos'] as List<dynamic>)
                .map(
                  (photo) =>
                      GalleryPhoto.fromJson(photo as Map<String, dynamic>),
                )
                .toList(),
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'sourceUrl': sourceUrl,
    'photos': photos.map((photo) => photo.toJson()).toList(),
  };
}
