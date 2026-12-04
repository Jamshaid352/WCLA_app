import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/project_info.dart';
import '../theme/app_colors.dart';
import 'wcla_asset_image.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({required this.project, required this.onTap, super.key});

  final ProjectInfo project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final id = switch (project.title) {
      'Conservation' => 'conservation',
      'Infrastructure' => 'infrastructure',
      'Tours & Events' => 'tours-events',
      _ => 'research-publications',
    };
    final title = AppLocalizations.of(
      context,
    ).content('project', id, 'title', project.title);
    return Material(
      key: ValueKey('project-card-${project.title}'),
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFF1E2D2)),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 9,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(19),
                child: WclaAssetImage(
                  project.image,
                  fit: BoxFit.cover,
                  semanticLabel: title,
                ),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x16000000), Color(0xD9000000)],
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: project.accent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(project.icon, size: 18, color: AppColors.ink),
                ),
              ),
              Positioned(
                left: 10,
                right: 10,
                bottom: 12,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                    shadows: [Shadow(color: Colors.black87, blurRadius: 5)],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(19),
                  ),
                  child: Container(height: 5, color: project.accent),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
