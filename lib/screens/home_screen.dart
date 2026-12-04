import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';
import '../models/historical_place.dart';
import '../models/heritage_slide.dart';
import '../models/project_info.dart';
import '../models/wcla_event.dart';
import '../state/app_preferences.dart';
import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_header.dart';
import '../widgets/destination_card.dart';
import '../widgets/experience_card.dart';
import '../widgets/hero_banner.dart';
import '../widgets/intro_heading.dart';
import '../widgets/notification_settings_sheet.dart';
import '../widgets/project_card.dart';
import '../widgets/section_title.dart';
import 'heritage_details_screen.dart';
import 'heritage_explore_screen.dart';
import 'search_screen.dart';
import 'historical_place_details_screen.dart';
import 'historical_places_screen.dart';
import 'event_details_screen.dart';
import 'about_pwca_screen.dart';
import 'contact_us_screen.dart';
import 'projects_screen.dart';
import 'project_category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.isActive,
    required this.onNavigateToTab,
    super.key,
  });

  final bool isActive;
  final ValueChanged<int> onNavigateToTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.brown,
        ),
      );
  }

  Future<void> _toggleFavorite(HistoricalPlace place) async {
    try {
      await AppPreferencesScope.of(context).toggleFavorite(place.id);
    } catch (error) {
      if (mounted) {
        _showMessage(
          context.tr(
            'favorites.saveError',
            fallback: 'Could not save this place. Try again.',
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = AppContentScope.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.paper,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.brown,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        drawer: AppDrawer(onSelection: _handleDrawerSelection),
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppHeader(
                  onNotifications: _openNotificationSettings,
                  onSearch: _openSearch,
                ),
                const SizedBox(height: 17),
                const IntroHeading(),
                const SizedBox(height: 18),
                HeroBanner(
                  onTap: _openHeritageDetails,
                  onExplore: _openHeritageExplore,
                  slides: content.heritageSlides,
                  isActive: widget.isActive,
                ),
                const SizedBox(height: 24),
                SectionTitle(
                  title: context.tr(
                    'home.aboutProjects',
                    fallback: 'About Our Projects',
                  ),
                  onViewAll: _openProjects,
                ),
                const SizedBox(height: 12),
                _buildProjects(),
                const SizedBox(height: 24),
                SectionTitle(
                  title: context.tr('home.events', fallback: 'Cultural Events'),
                  onViewAll: () => widget.onNavigateToTab(2),
                ),
                const SizedBox(height: 12),
                _buildEvents(),
                const SizedBox(height: 24),
                SectionTitle(
                  title: context.tr(
                    'home.whatToSee',
                    fallback: 'What to See in Lahore',
                  ),
                  onViewAll: _openAllPlaces,
                ),
                const SizedBox(height: 12),
                _buildDestinations(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openHeritageDetails(HeritageSlide slide) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HeritageDetailsScreen(slide: slide),
      ),
    );
  }

  void _openHeritageExplore() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const HeritageExploreScreen()),
    );
  }

  void _openSearch() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const SearchScreen()));
  }

  void _openNotificationSettings() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.paper,
      builder: (_) => const NotificationSettingsSheet(),
    );
  }

  void _openProject(ProjectInfo project) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProjectCategoryScreen(project: project),
      ),
    );
  }

  void _openPlace(HistoricalPlace place) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HistoricalPlaceDetailsScreen(place: place),
      ),
    );
  }

  void _openEvent(WclaEvent event) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => EventDetailsScreen(event: event)),
    );
  }

  void _openAllPlaces() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const HistoricalPlacesScreen()),
    );
  }

  void _openProjects() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const ProjectsScreen()));
  }

  void _handleDrawerSelection(String selection) {
    switch (selection) {
      case 'tours':
        widget.onNavigateToTab(3);
      case 'events':
        widget.onNavigateToTab(2);
      case 'heritage':
        widget.onNavigateToTab(1);
      case 'about':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const AboutPwcaScreen()),
        );
      case 'contact':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const ContactUsScreen()),
        );
      default:
        break;
    }
  }

  Widget _buildProjects() {
    final projects = AppContentScope.of(context).projects;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return SizedBox(
      height: (126 + ((textScale - 1) * 18).clamp(0, 36)).toDouble(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth =
              constraints.maxWidth >= 680
                  ? (constraints.maxWidth - 42) / 4
                  : 138.0;
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: projects.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final project = projects[index];
              return SizedBox(
                width: cardWidth,
                child: ProjectCard(
                  project: project,
                  onTap: () => _openProject(project),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildDestinations() {
    final places = AppContentScope.of(context).places;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return SizedBox(
      height: (180 + ((textScale - 1) * 22).clamp(0, 44)).toDouble(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = constraints.maxWidth >= 680 ? 220.0 : 170.0;
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: places.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final place = places[index];
              return SizedBox(
                width: cardWidth,
                child: DestinationCard(
                  destination: place,
                  isFavorite: AppPreferencesScope.of(
                    context,
                  ).isFavorite(place.id),
                  onFavorite: () => _toggleFavorite(place),
                  onTap: () => _openPlace(place),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEvents() {
    final events = AppContentScope.of(context).events;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return SizedBox(
      height: (205 + ((textScale - 1) * 28).clamp(0, 50)).toDouble(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = constraints.maxWidth >= 680 ? 300.0 : 250.0;
          final localizations = AppLocalizations.of(context);
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: events.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final event = events[index];
              return SizedBox(
                width: cardWidth,
                child: ExperienceCard(
                  key: ValueKey('home-event-card-${event.id}'),
                  title: localizations.content(
                    'event',
                    event.id,
                    'title',
                    event.title,
                  ),
                  description: localizations.content(
                    'event',
                    event.id,
                    'description',
                    event.description,
                  ),
                  imageAsset: event.imageAsset,
                  onTap: () => _openEvent(event),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
