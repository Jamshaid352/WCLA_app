import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import 'admin_panel_screen.dart';
import 'about_pwca_screen.dart';
import 'contact_us_screen.dart';
import 'gallery_screen.dart';
import 'heritage_map_screen.dart';
import 'language_screen.dart';
import 'projects_screen.dart';
import 'publications_screen.dart';
import 'saved_places_screen.dart';
import 'shop_bookings_screen.dart';
import 'shoot_rates_screen.dart';
import 'tourist_transport_screen.dart';
import 'virtual_tours_screen.dart';

class _MoreItem {
  const _MoreItem(this.id, this.title, this.subtitle, this.icon);

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
}

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  static const _items = [
    _MoreItem(
      'about',
      'About PWCA',
      'Learn about the authority and its heritage mission.',
      Icons.info_outline_rounded,
    ),
    _MoreItem(
      'projects',
      'Projects',
      'Conservation, infrastructure, tours and research.',
      Icons.account_balance_outlined,
    ),
    _MoreItem(
      'gallery',
      'Gallery',
      'Photographs from WCLA collections.',
      Icons.photo_library_outlined,
    ),
    _MoreItem(
      'virtual-tours',
      'Virtual Tours',
      'Explore the official Royal Trail virtual tour.',
      Icons.view_in_ar_outlined,
    ),
    _MoreItem(
      'publications',
      'Publications',
      'Books, brochures, research papers and maps.',
      Icons.menu_book_outlined,
    ),
    _MoreItem(
      'transport',
      'Tourist Transport',
      'Official coaster, Hiace and rickshaw options.',
      Icons.directions_bus_outlined,
    ),
    _MoreItem(
      'shop',
      'Shop & Bookings',
      'Official shop, tours, shoot rates and event calendar.',
      Icons.storefront_outlined,
    ),
    _MoreItem(
      'rates',
      'Shoot & Event Rates',
      'Published photography and filming rates for WCLA locations.',
      Icons.camera_alt_outlined,
    ),
    _MoreItem(
      'volunteer',
      'Volunteer',
      'Find out how to support WCLA programmes.',
      Icons.volunteer_activism_outlined,
    ),
    _MoreItem(
      'contact',
      'Contact Us',
      'Official public information contact details.',
      Icons.contact_phone_outlined,
    ),
    _MoreItem(
      'saved',
      'Saved Places',
      'Your locally saved heritage places.',
      Icons.favorite_border_rounded,
    ),
    _MoreItem(
      'map',
      'Heritage Map',
      'Find heritage places and directions.',
      Icons.map_outlined,
    ),
    _MoreItem(
      'language',
      'Language',
      'Choose English or Urdu.',
      Icons.language_rounded,
    ),
    _MoreItem(
      'website',
      'Discover more',
      'Browse more heritage stories and experiences.',
      Icons.explore_outlined,
    ),
    _MoreItem(
      'admin',
      'Admin panel',
      'Sign in to manage app content.',
      Icons.admin_panel_settings_outlined,
    ),
  ];

  void _openItem(BuildContext context, String id) {
    late final Widget screen;
    switch (id) {
      case 'admin':
        screen = const AdminPanelScreen();
      case 'about':
        screen = const AboutPwcaScreen();
      case 'projects':
        screen = const ProjectsScreen();
      case 'gallery':
        screen = const GalleryScreen();
      case 'virtual-tours':
        screen = const VirtualToursScreen();
      case 'publications':
        screen = const PublicationsScreen();
      case 'transport':
        screen = const TouristTransportScreen();
      case 'shop':
        screen = const ShopBookingsScreen();
      case 'rates':
        screen = const ShootRatesScreen();
      case 'volunteer':
        _openVolunteer(context);
        return;
      case 'contact':
        screen = const ContactUsScreen();
      case 'saved':
        screen = const SavedPlacesScreen();
      case 'map':
        screen = const HeritageMapScreen();
      case 'language':
        screen = const LanguageScreen();
      case 'website':
        _openWebsite(context);
        return;
      default:
        return;
    }

    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  Future<void> _openWebsite(BuildContext context) async {
    try {
      final opened = await launchInAppBrowser(
        context,
        Uri.parse('https://walledcitylahore.gop.pk/'),
        title: 'Discover more',
      );
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'website.error',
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
                'website.error',
                fallback: 'Could not open the WCLA website.',
              ),
            ),
          ),
        );
      }
    }
  }

  Future<void> _openVolunteer(BuildContext context) async {
    try {
      final opened = await launchInAppBrowser(
        context,
        Uri.https('walledcitylahore.gop.pk', '/become-a-volunteer/'),
        title: 'Volunteer',
      );
      if (!opened && context.mounted) _showWebsiteError(context);
    } catch (error) {
      if (context.mounted) _showWebsiteError(context);
    }
  }

  void _showWebsiteError(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            'website.error',
            fallback: 'Could not open the WCLA website.',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('more.title', fallback: 'More')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(17, 10, 17, 96),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(5, 0, 5, 14),
            child: Text(
              context.tr(
                'more.description',
                fallback:
                    'Explore WCLA information, services and heritage resources.',
              ),
              style: TextStyle(
                color: Color(0xFF66544A),
                fontSize: 14,
                height: 1.45,
              ),
            ),
          ),
          for (final item in _items) ...[
            Card(
              margin: EdgeInsets.zero,
              color: const Color(0xFFFFFCF8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: const BorderSide(color: Color(0xFFEEDFCF)),
              ),
              child: ListTile(
                key: ValueKey('more-${item.id}'),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 5,
                ),
                leading: Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1DE),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(item.icon, color: AppColors.copper),
                ),
                title: Text(
                  context.tr(_titleKey(item.id), fallback: item.title),
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                subtitle: Text(
                  context.tr(_subtitleKey(item.id), fallback: item.subtitle),
                  style: const TextStyle(
                    color: Color(0xFF756256),
                    fontSize: 12,
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.copper,
                ),
                onTap: () => _openItem(context, item.id),
              ),
            ),
            const SizedBox(height: 9),
          ],
        ],
      ),
    );
  }

  String _titleKey(String id) => switch (id) {
    'admin' => 'more.admin',
    'about' => 'more.about',
    'projects' => 'more.projects',
    'gallery' => 'more.gallery',
    'virtual-tours' => 'more.virtualTours',
    'publications' => 'more.publications',
    'transport' => 'more.transport',
    'shop' => 'more.shop',
    'rates' => 'more.rates',
    'volunteer' => 'more.volunteer',
    'contact' => 'more.contact',
    'saved' => 'more.favorites',
    'map' => 'more.map',
    'language' => 'more.language',
    _ => 'more.website',
  };

  String _subtitleKey(String id) => switch (id) {
    'admin' => 'more.adminDescription',
    'about' => 'more.aboutDescription',
    'projects' => 'more.projectsDescription',
    'gallery' => 'more.galleryDescription',
    'virtual-tours' => 'more.virtualToursDescription',
    'publications' => 'more.publicationsDescription',
    'transport' => 'more.transportDescription',
    'shop' => 'more.shopDescription',
    'rates' => 'more.ratesDescription',
    'volunteer' => 'more.volunteerDescription',
    'contact' => 'more.contactDescription',
    'saved' => 'more.favoritesDescription',
    'map' => 'more.mapDescription',
    'language' => 'more.languageDescription',
    _ => 'more.websiteDescription',
  };
}
