import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/project_info.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class ProjectCategoryScreen extends StatelessWidget {
  const ProjectCategoryScreen({required this.project, super.key});

  final ProjectInfo project;

  Future<void> _openOfficialPage(BuildContext context) async {
    try {
      final opened = await launchInAppBrowser(
        context,
        Uri.parse(project.sourceUrl),
      );
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'projects.openError',
                fallback: 'Could not open the WCLA website.',
              ),
            ),
          ),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'projects.openError',
                fallback: 'Could not open the WCLA website.',
              ),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final id = switch (project.title) {
      'Conservation' => 'conservation',
      'Infrastructure' => 'infrastructure',
      'Tours & Events' => 'tours-events',
      _ => 'research-publications',
    };
    final title = localizations.content('project', id, 'title', project.title);
    final description = localizations.content(
      'project',
      id,
      'description',
      project.description,
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('projects.title', fallback: 'WCLA Projects')),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          AspectRatio(
            aspectRatio: 1.55,
            child: Stack(
              fit: StackFit.expand,
              children: [
                WclaAssetImage(
                  project.image,
                  fit: BoxFit.cover,
                  semanticLabel: title,
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xD9000000)],
                    ),
                  ),
                ),
                Positioned(
                  left: 22,
                  right: 22,
                  bottom: 20,
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'serif',
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(21, 21, 21, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF5D4B40),
                    fontSize: 16,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 23),
                _SectionHeading(
                  title: context.tr(
                    'projects.gallery',
                    fallback: 'Project photographs',
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 150,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: project.gallery.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 11),
                    itemBuilder: (context, index) {
                      final photo = project.gallery[index];
                      return SizedBox(
                        width: 218,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              WclaAssetImage(
                                photo.asset,
                                fit: BoxFit.cover,
                                semanticLabel: photo.caption,
                              ),
                              const DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Color(0xC9000000),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 12,
                                right: 12,
                                bottom: 11,
                                child: Text(
                                  photo.caption,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                _SectionHeading(
                  title: context.tr(
                    'projects.details',
                    fallback: 'Project details',
                  ),
                ),
                const SizedBox(height: 10),
                for (final detail in project.details)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 11),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          color: AppColors.copper,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            detail,
                            style: const TextStyle(
                              color: AppColors.ink,
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _openOfficialPage(context),
                    icon: const Icon(Icons.menu_book_outlined),
                    label: Text(
                      context.tr(
                        'projects.readMore',
                        fallback: 'See more',
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.brown,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  context.tr(
                    'projects.source',
                    fallback:
                        'Project information and photographs: Punjab Walled Cities & Heritage Areas Authority.',
                  ),
                  style: TextStyle(
                    color: Color(0xFF88776B),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.ink,
        fontFamily: 'serif',
        fontSize: 21,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}
