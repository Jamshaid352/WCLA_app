import 'package:flutter/material.dart';

class ProjectPhoto {
  const ProjectPhoto({required this.asset, required this.caption});

  final String asset;
  final String caption;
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
}
