import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../state/app_preferences.dart';
import '../theme/app_colors.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final preferences = AppPreferencesScope.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('language.title', fallback: 'Select language')),
      ),
      body:
          !preferences.isLoaded
              ? const Center(child: CircularProgressIndicator())
              : preferences.storageError != null
              ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        context.tr(
                          'language.error',
                          fallback: 'Could not save your language preference.',
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      FilledButton(
                        onPressed: preferences.reload,
                        child: Text(
                          context.tr('common.retry', fallback: 'Retry'),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              : ListView(
                padding: const EdgeInsets.all(18),
                children: [
                  _LanguageOption(
                    locale: const Locale('en'),
                    label: context.tr('language.english', fallback: 'English'),
                    subtitle: 'English',
                    selected: preferences.locale.languageCode == 'en',
                    onSelected: () => _select(context, const Locale('en')),
                  ),
                  const SizedBox(height: 10),
                  _LanguageOption(
                    locale: const Locale('ur'),
                    label: context.tr('language.urdu', fallback: 'Urdu'),
                    subtitle: 'اردو',
                    selected: preferences.locale.languageCode == 'ur',
                    onSelected: () => _select(context, const Locale('ur')),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    context.tr(
                      'language.description',
                      fallback:
                          'The selected language applies across supported app screens.',
                    ),
                    style: const TextStyle(
                      color: Color(0xFF756256),
                      height: 1.45,
                    ),
                  ),
                ],
              ),
    );
  }

  Future<void> _select(BuildContext context, Locale locale) async {
    try {
      await AppPreferencesScope.of(context).setLanguage(locale);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'language.error',
                fallback: 'Could not save your language preference.',
              ),
            ),
          ),
        );
      }
    }
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.locale,
    required this.label,
    required this.subtitle,
    required this.selected,
    required this.onSelected,
  });

  final Locale locale;
  final String label;
  final String subtitle;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: const Color(0xFFFFFCF8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(
          color: selected ? AppColors.copper : const Color(0xFFEEDFCF),
          width: selected ? 1.5 : 1,
        ),
      ),
      child: RadioListTile<Locale>(
        value: locale,
        groupValue: selected ? locale : null,
        onChanged: (_) => onSelected(),
        title: Text(
          label,
          style: const TextStyle(
            color: AppColors.ink,
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: Text(subtitle),
        activeColor: AppColors.copper,
      ),
    );
  }
}
