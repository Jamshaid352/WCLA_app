import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class AboutPwcaScreen extends StatelessWidget {
  const AboutPwcaScreen({super.key});

  Future<void> _openOfficialPage(BuildContext context) async {
    try {
      final opened = await launchInAppBrowser(
        context,
        Uri.parse('https://walledcitylahore.gop.pk/about-pwca/'),
        title: 'Continue reading',
      );
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'about.openError',
                fallback: 'Could not open this page. Try again.',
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
                'about.openError',
                fallback: 'Could not open this page. Try again.',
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
        title: Text(context.tr('about.title', fallback: 'About PWCA')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: WclaAssetImage(
              'assets/heritage/walled-city.jpg',
              semanticLabel: 'Walled City of Lahore',
              width: double.infinity,
              height: 225,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            context.tr(
              'contact.authority',
              fallback: 'Punjab Walled Cities & Heritage Areas Authority',
            ),
            style: TextStyle(
              color: AppColors.ink,
              fontFamily: 'serif',
              fontSize: 25,
              height: 1.15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.tr(
              'about.description',
              fallback:
                  'The Walled City of Lahore is a living cultural centre of historic markets, World Heritage Sites, monuments, traditional bazaars, havelis and museums. Punjab Walled Cities & Heritage Areas Authority (PWCA) is an autonomous Government of Punjab authority established in 2012 to preserve, conserve and administer the Walled City and heritage areas.',
            ),
            style: TextStyle(
              color: Color(0xFF5D4B40),
              fontSize: 15,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 22),
          _AboutSection(
            title: context.tr('about.historyTitle', fallback: 'Our history'),
            body: context.tr(
              'about.history',
              fallback:
                  'The Government of Punjab and the World Bank launched the Sustainable Development of Walled City Lahore Project in 2006. The Aga Khan Trust for Culture joined in 2007 for execution and technical assistance. The Punjab Walled City Authority Act was published in the Gazette on 18 April 2012, and the authority was established that year.',
            ),
          ),
          const SizedBox(height: 18),
          _AboutSection(
            title: context.tr('about.objectivesTitle', fallback: 'Our mandate'),
            body: context.tr(
              'about.objectivesIntro',
              fallback:
                  'PWCA’s work combines heritage conservation with the wellbeing of the communities who live and work in historic areas.',
            ),
          ),
          const SizedBox(height: 10),
          _ObjectiveRow(
            icon: Icons.account_balance_outlined,
            text: context.tr(
              'about.objectiveHeritage',
              fallback:
                  'Conserve the tangible and intangible heritage of Punjab’s walled cities.',
            ),
          ),
          _ObjectiveRow(
            icon: Icons.people_outline_rounded,
            text: context.tr(
              'about.objectiveCommunity',
              fallback:
                  'Support residents’ quality of life and sustainable activity in historic communities.',
            ),
          ),
          _ObjectiveRow(
            icon: Icons.travel_explore_outlined,
            text: context.tr(
              'about.objectiveTourism',
              fallback:
                  'Promote tourism and the distinctive cultural heritage of the Walled City.',
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () => _openOfficialPage(context),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: Text(
              context.tr('about.readMore', fallback: 'Continue reading'),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.brown,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.ink,
            fontFamily: 'serif',
            fontSize: 21,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          body,
          style: const TextStyle(
            color: Color(0xFF5D4B40),
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _ObjectiveRow extends StatelessWidget {
  const _ObjectiveRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.copper, size: 21),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Color(0xFF5D4B40), height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}
