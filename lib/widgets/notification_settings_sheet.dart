import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/local_notification_service.dart';
import '../theme/app_colors.dart';

class NotificationSettingsSheet extends StatefulWidget {
  const NotificationSettingsSheet({super.key});

  @override
  State<NotificationSettingsSheet> createState() =>
      _NotificationSettingsSheetState();
}

class _NotificationSettingsSheetState extends State<NotificationSettingsSheet> {
  late final Future<_NotificationPrefs> _initialPreference;
  bool? _chandniEnabled;
  bool? _dailyTipEnabled;
  bool _isUpdating = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initialPreference = _loadPrefs();
  }

  Future<_NotificationPrefs> _loadPrefs() async {
    final service = LocalNotificationService.instance;
    return _NotificationPrefs(
      chandni: await service.isReminderEnabled(),
      dailyTip: await service.isDailyTipEnabled(),
    );
  }

  Future<void> _setChandni(bool enabled) async {
    setState(() {
      _isUpdating = true;
      _errorMessage = null;
    });
    try {
      final accepted = await LocalNotificationService.instance
          .setReminderEnabled(enabled);
      if (!mounted) return;
      setState(() {
        _chandniEnabled = accepted && enabled;
        if (!accepted) {
          _errorMessage = context.tr(
            'notifications.permissionDenied',
            fallback:
                'Allow notifications in your device settings to enable reminders.',
          );
        }
      });
    } catch (error) {
      if (!mounted) return;
      setState(
        () =>
            _errorMessage = context.tr(
              'notifications.error',
              fallback: 'The reminder could not be updated. Please try again.',
            ),
      );
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  Future<void> _setDailyTip(bool enabled) async {
    setState(() {
      _isUpdating = true;
      _errorMessage = null;
    });
    try {
      final accepted = await LocalNotificationService.instance
          .setDailyTipEnabled(enabled);
      if (!mounted) return;
      setState(() {
        _dailyTipEnabled = accepted && enabled;
        if (!accepted) {
          _errorMessage = context.tr(
            'notifications.permissionDenied',
            fallback:
                'Allow notifications in your device settings to enable reminders.',
          );
        }
      });
    } catch (error) {
      if (!mounted) return;
      setState(
        () =>
            _errorMessage = context.tr(
              'notifications.error',
              fallback: 'The reminder could not be updated. Please try again.',
            ),
      );
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: FutureBuilder<_NotificationPrefs>(
          future: _initialPreference,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text(
                context.tr(
                  'notifications.error',
                  fallback: 'Reminder settings could not be loaded.',
                ),
              );
            }
            if (!snapshot.hasData) {
              return const SizedBox(
                height: 110,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            final chandni = _chandniEnabled ?? snapshot.data!.chandni;
            final dailyTip = _dailyTipEnabled ?? snapshot.data!.dailyTip;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFB7A394),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 17),
                Text(
                  context.tr(
                    'notifications.title',
                    fallback: 'Local reminders',
                  ),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  context.tr(
                    'notifications.description',
                    fallback:
                        'Choose which WCLA reminders may appear on this device. Your choice is saved locally.',
                  ),
                  style: const TextStyle(color: AppColors.body, height: 1.45),
                ),
                const SizedBox(height: 14),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: dailyTip,
                  onChanged: _isUpdating ? null : _setDailyTip,
                  title: Text(
                    context.tr(
                      'notifications.dailyTip',
                      fallback: 'Daily heritage tip',
                    ),
                  ),
                  subtitle: Text(
                    context.tr(
                      'notifications.dailyTipSchedule',
                      fallback: 'Every day at 10:00 AM (Lahore time)',
                    ),
                  ),
                  activeColor: AppColors.brown,
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: chandni,
                  onChanged: _isUpdating ? null : _setChandni,
                  title: Text(
                    context.tr(
                      'notifications.chandniReminder',
                      fallback: 'Chandni Raatain reminder',
                    ),
                  ),
                  subtitle: Text(
                    context.tr(
                      'notifications.schedule',
                      fallback: 'Saturdays at 6:00 PM (Lahore time)',
                    ),
                  ),
                  activeColor: AppColors.brown,
                ),
                if (_isUpdating)
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: LinearProgressIndicator(),
                  ),
                if (_errorMessage case final message?)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      message,
                      style: const TextStyle(color: AppColors.copper),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NotificationPrefs {
  const _NotificationPrefs({required this.chandni, required this.dailyTip});

  final bool chandni;
  final bool dailyTip;
}
