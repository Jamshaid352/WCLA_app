import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import 'wcla_asset_image.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({required this.onSelection, super.key});

  final ValueChanged<String> onSelection;

  @override
  Widget build(BuildContext context) {
    const links = [
      ('home', 'nav.home', 'Home', Icons.home_outlined),
      (
        'heritage',
        'drawer.heritage',
        'Heritage sites',
        Icons.account_balance_outlined,
      ),
      ('tours', 'nav.tours', 'Tours', Icons.confirmation_number_outlined),
      ('events', 'nav.events', 'Events', Icons.event_outlined),
      ('about', 'drawer.about', 'About PWCA', Icons.info_outline_rounded),
      ('contact', 'drawer.contact', 'Contact', Icons.phone_outlined),
    ];

    return Drawer(
      backgroundColor: AppColors.paper,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
              child: Row(
                children: [
                  WclaAssetImage(
                    'assets/wcla-logo.jpeg',
                    fit: BoxFit.contain,
                    width: 48,
                    height: 62,
                    semanticLabel: 'Walled City of Lahore Authority logo',
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Walled City of Lahore',
                      style: TextStyle(
                        color: AppColors.ink,
                        fontFamily: 'serif',
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            for (final (id, labelKey, fallback, icon) in links)
              ListTile(
                leading: Icon(icon, color: AppColors.copper),
                title: Text(context.tr(labelKey, fallback: fallback)),
                onTap: () {
                  Navigator.of(context).pop();
                  if (id != 'home') onSelection(id);
                },
              ),
          ],
        ),
      ),
    );
  }
}
