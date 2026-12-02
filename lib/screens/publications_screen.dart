import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class _PublicationCollection {
  const _PublicationCollection({
    required this.title,
    required this.description,
    required this.image,
    required this.url,
  });

  final String title;
  final String description;
  final String image;
  final String url;
}

class PublicationsScreen extends StatelessWidget {
  const PublicationsScreen({super.key});

  static const _collections = [
    _PublicationCollection(
      title: 'Books',
      description: 'Books about Lahore’s historic places and heritage.',
      image: 'assets/projects/research/books.png',
      url: 'https://walledcitylahore.gop.pk/research-publication/books/',
    ),
    _PublicationCollection(
      title: 'Brochures',
      description: 'WCLA brochures and visitor reference material.',
      image: 'assets/projects/research/brochures.png',
      url: 'https://walledcitylahore.gop.pk/research-publication/brochures/',
    ),
    _PublicationCollection(
      title: 'Research Papers',
      description: 'Research on historic buildings, conservation and Lahore.',
      image: 'assets/projects/research/research-papers.png',
      url:
          'https://walledcitylahore.gop.pk/research-publication/research-papers/',
    ),
    _PublicationCollection(
      title: 'Maps',
      description: 'Maps for exploring Lahore’s heritage and historic areas.',
      image: 'assets/projects/research/maps.png',
      url: 'https://walledcitylahore.gop.pk/research-publication/maps/',
    ),
  ];

  Future<void> _openCollection(
    BuildContext context,
    _PublicationCollection collection,
  ) async {
    try {
      final opened = await launchInAppBrowser(
        context,
        Uri.parse(collection.url),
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('publications.title', fallback: 'Publications')),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        itemCount: _collections.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final collection = _collections[index];
          final collectionKeys = const [
            ('publication.books', 'publication.booksDescription'),
            ('publication.brochures', 'publication.brochuresDescription'),
            ('publication.research', 'publication.researchDescription'),
            ('publication.maps', 'publication.mapsDescription'),
          ];
          final keys = collectionKeys[index];
          return Material(
            color: const Color(0xFFFFFCF8),
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: ValueKey('publication-${collection.title}'),
              onTap: () => _openCollection(context, collection),
              child: SizedBox(
                height: 118,
                child: Row(
                  children: [
                    SizedBox(
                      width: 125,
                      height: double.infinity,
                      child: WclaAssetImage(
                        collection.image,
                        fit: BoxFit.cover,
                        semanticLabel: collection.title,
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
                              context.tr(keys.$1, fallback: collection.title),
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
                                fallback: collection.description,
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
                    const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(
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
