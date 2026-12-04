import 'package:flutter/material.dart';

class ProjectPhoto {
  const ProjectPhoto({required this.asset, required this.caption});

  final String asset;
  final String caption;

  factory ProjectPhoto.fromJson(Map<String, dynamic> json) => ProjectPhoto(
    asset: json['asset'] as String,
    caption: json['caption'] as String,
  );

  Map<String, dynamic> toJson() => {'asset': asset, 'caption': caption};
}

class ProjectInfo {
  const ProjectInfo({
    required this.title,
    required this.icon,
    required this.accent,
    required this.image,
    required this.description,
    required this.details,
    required this.gallery,
    required this.sourceUrl,
  });

  final String title;
  final IconData icon;
  final Color accent;
  final String image;
  final String description;
  final List<String> details;
  final List<ProjectPhoto> gallery;
  final String sourceUrl;

  factory ProjectInfo.fromJson(Map<String, dynamic> json) => ProjectInfo(
    title: json['title'] as String,
    icon: IconData(
      json['iconCodePoint'] as int,
      fontFamily: json['iconFontFamily'] as String? ?? 'MaterialIcons',
    ),
    accent: Color(json['accentValue'] as int),
    image: json['image'] as String,
    description: json['description'] as String,
    details: (json['details'] as List<dynamic>).cast<String>(),
    gallery:
        (json['gallery'] as List<dynamic>)
            .map(
              (photo) =>
                  ProjectPhoto.fromJson(photo as Map<String, dynamic>),
            )
            .toList(),
    sourceUrl: json['sourceUrl'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-'),
    'title': title,
    'iconCodePoint': icon.codePoint,
    'iconFontFamily': icon.fontFamily,
    'accentValue': accent.toARGB32(),
    'image': image,
    'description': description,
    'details': details,
    'gallery': gallery.map((photo) => photo.toJson()).toList(),
    'sourceUrl': sourceUrl,
  };
}
