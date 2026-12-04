import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class PublicationsScreen extends StatelessWidget {
  const PublicationsScreen({super.key});

  Future<void> _openCollection(
    BuildContext context,
    Map<String, dynamic> collection,
  ) async {
    try {
      final url = collection['url'] as String?;
      if (url == null || url.isEmpty) return;
      final opened = await launchInAppBrowser(
        context,
        Uri.parse(url),
      );
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'publication.openError',
                fallback: 'Could not open the WCLA publication.',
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
                'publication.openError',
                fallback: 'Could not open the WCLA publication.',
              ),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final collections = AppContentScope.of(context).records('publications');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('publications.title', fallback: 'Publications')),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        itemCount: collections.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final collection = collections[index];
          final id = collection['id'] as String? ?? '';
          final keys = switch (id) {
            'books' => ('publication.books', 'publication.booksDescription'),
            'brochures' => (
              'publication.brochures',
              'publication.brochuresDescription',
            ),
            'research-papers' => (
              'publication.research',
              'publication.researchDescription',
            ),
            'maps' => ('publication.maps', 'publication.mapsDescription'),
            _ => ('', ''),
          };
          final image = collection['image'] as String? ?? '';
          final title = collection['title'] as String? ?? '';
          final description = collection['description'] as String? ?? '';
          final url = collection['url'] as String?;
          return Material(
            color: const Color(0xFFFFFCF8),
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: ValueKey('publication-$id'),
              onTap: url == null || url.isEmpty
                  ? null
                  : () => _openCollection(context, collection),
              child: SizedBox(
                height: 118,
                child: Row(
                  children: [
                    SizedBox(
                      width: 125,
                      height: double.infinity,
                      child: WclaAssetImage(
                        image,
                        fit: BoxFit.cover,
                        semanticLabel: title,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(13),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              context.tr(keys.$1, fallback: title),
                              style: const TextStyle(
                                color: AppColors.ink,
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              context.tr(
                                keys.$2,
                                fallback: description,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF66544A),
                                fontSize: 12,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child:
                          url == null || url.isEmpty
                              ? const SizedBox.shrink()
                              : Icon(
                                Icons.open_in_new,
                                color: AppColors.copper,
                                size: 19,
                              ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
