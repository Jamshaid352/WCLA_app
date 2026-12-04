import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  static const _phone = '+924299204216';
  static const _phoneDisplay = '+92 42 99204216';
  static const _email = 'walledcitylahore@gmail.com';
  static const _address = '54 Lawrence Road, Lahore, Pakistan';
  static final _officialContactUrl = Uri.parse(
    'https://walledcitylahore.gop.pk/contact/',
  );

  Future<void> _launch(BuildContext context, Uri uri) async {
    if (!context.mounted) return;
    try {
      final opening =
          uri.scheme == 'http' || uri.scheme == 'https'
              ? launchInAppBrowser(context, uri)
              : launchUrl(uri, mode: LaunchMode.externalApplication);
      final opened = await opening;
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'contact.openError',
                fallback: 'Could not open the selected contact app.',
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
                'contact.openError',
                fallback: 'Could not open the selected contact app.',
              ),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final phone = context.tr('contact.phoneDial', fallback: _phone);
    final phoneDisplay = context.tr(
      'contact.phoneValue',
      fallback: _phoneDisplay,
    );
    final email = context.tr('contact.emailValue', fallback: _email);
    final address = context.tr('contact.addressValue', fallback: _address);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('contact.title', fallback: 'Contact Us')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(19, 12, 19, 24),
        children: [
          Text(
            context.tr('contact.getInTouch', fallback: 'Get in touch'),
            style: TextStyle(
              color: AppColors.ink,
              fontFamily: 'serif',
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            context.tr(
              'contact.authority',
              fallback: 'Punjab Walled Cities & Heritage Areas Authority',
            ),
            style: TextStyle(color: Color(0xFF66544A), height: 1.45),
          ),
          const SizedBox(height: 18),
          _ContactTile(
            icon: Icons.location_on_outlined,
            title: context.tr('contact.address', fallback: 'Office address'),
            value: address,
            onTap: () => _openAddress(context),
          ),
          const SizedBox(height: 10),
          _ContactTile(
            icon: Icons.phone_outlined,
            title: context.tr('contact.phone', fallback: 'Office phone'),
            value: phoneDisplay,
            onTap: () => _launch(context, Uri(scheme: 'tel', path: phone)),
          ),
          const SizedBox(height: 10),
          _ContactTile(
            icon: Icons.email_outlined,
            title: context.tr('contact.email', fallback: 'Email'),
            value: email,
            onTap: () => _launch(context, Uri(scheme: 'mailto', path: email)),
          ),
          const SizedBox(height: 17),
          Text(
            context.tr(
              'contact.source',
              fallback:
                  'Contact information is from the official PWCA Public Information Officer page.',
            ),
            style: TextStyle(
              color: Color(0xFF756256),
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            key: const ValueKey('open-official-contact-page'),
            onPressed: () => _launch(context, _officialContactUrl),
            icon: const Icon(Icons.mail_outline_rounded),
            label: Text(
              context.tr(
                'contact.officialPage',
                fallback: 'More contact info',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openAddress(BuildContext context) {
    final address = context.tr('contact.addressValue', fallback: _address);
    final uri = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': address,
    });
    return _launch(context, uri);
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: const Color(0xFFFFFCF8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: const BorderSide(color: Color(0xFFEEDFCF)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: AppColors.copper),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.ink,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: Text(value),
        trailing:
            onTap == null
                ? null
                : const Icon(
                  Icons.open_in_new,
                  size: 17,
                  color: AppColors.copper,
                ),
      ),
    );
  }
}
