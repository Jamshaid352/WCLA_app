import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/project_info.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../widgets/project_card.dart';
import 'project_category_screen.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  void _openProject(BuildContext context, ProjectInfo project) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProjectCategoryScreen(project: project),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final projects = AppContentScope.of(context).projects;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('projects.title', fallback: 'WCLA Projects')),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 700 ? 3 : 2;
          return GridView.builder(
            padding: const EdgeInsets.all(18),
            itemCount: projects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: .9,
            ),
            itemBuilder: (context, index) {
              final project = projects[index];
              return ProjectCard(
                project: project,
                onTap: () => _openProject(context, project),
              );
            },
          );
        },
      ),
    );
  }
}
