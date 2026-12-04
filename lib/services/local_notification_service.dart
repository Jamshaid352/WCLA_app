import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;

class LocalNotificationService {
  LocalNotificationService._();

  static final instance = LocalNotificationService._();
  static const _enabledKey = 'chandni_raatain_reminder_enabled';
  static const _dailyTipKey = 'daily_heritage_tip_enabled';
  static const _welcomeShownKey = 'welcome_notification_shown';
  static const _chandniReminderId = 1301;
  static const _dailyTipId = 1302;
  static const _welcomeId = 1303;

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  Future<void>? _initialization;

  Future<void> bootstrap() async {
    try {
      await _ensureInitialized();
      final preferences = await SharedPreferences.getInstance();
      if (preferences.getBool(_enabledKey) ?? false) {
        await _scheduleChandniReminder();
      }
      if (preferences.getBool(_dailyTipKey) ?? true) {
        await preferences.setBool(_dailyTipKey, true);
        await _scheduleDailyHeritageTip();
      }
      await _maybeShowWelcome(preferences);
    } catch (_) {
      // Notifications are optional; never block app startup.
    }
  }

  Future<bool> isReminderEnabled() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_enabledKey) ?? false;
  }

  Future<bool> isDailyTipEnabled() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_dailyTipKey) ?? true;
  }

  Future<bool> setReminderEnabled(bool enabled) async {
    final preferences = await SharedPreferences.getInstance();
    if (enabled) {
      await _ensureInitialized();
      final permissionGranted = await _requestPermission();
      if (!permissionGranted) return false;
      await _scheduleChandniReminder();
    } else {
      await _ensureInitialized();
      await _notifications.cancel(_chandniReminderId);
    }

    final saved = await preferences.setBool(_enabledKey, enabled);
    if (!saved) {
      if (enabled) await _notifications.cancel(_chandniReminderId);
      throw StateError('The reminder preference could not be saved.');
    }
    return true;
  }

  Future<bool> setDailyTipEnabled(bool enabled) async {
    final preferences = await SharedPreferences.getInstance();
    if (enabled) {
      await _ensureInitialized();
      final permissionGranted = await _requestPermission();
      if (!permissionGranted) return false;
      await _scheduleDailyHeritageTip();
    } else {
      await _ensureInitialized();
      await _notifications.cancel(_dailyTipId);
    }

    final saved = await preferences.setBool(_dailyTipKey, enabled);
    if (!saved) {
      if (enabled) await _notifications.cancel(_dailyTipId);
      throw StateError('The daily tip preference could not be saved.');
    }
    return true;
  }

  Future<void> _ensureInitialized() async {
    final existing = _initialization;
    if (existing != null) {
      await existing;
      return;
    }

    final initialization = _initialize();
    _initialization = initialization;
    try {
      await initialization;
    } catch (_) {
      _initialization = null;
      rethrow;
    }
  }

  Future<void> _initialize() async {
    timezone_data.initializeTimeZones();
    timezone.setLocalLocation(timezone.getLocation('Asia/Karachi'));
    final initialized = await _notifications.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
    );
    if (initialized != true) {
      throw StateError('Local notifications could not be initialized.');
    }

    final android =
        _notifications
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
    await android?.createNotificationChannel(
      const AndroidNotificationChannel(
        'wcla_event_reminders',
        'Event reminders',
        description: 'Optional reminders for WCLA cultural events.',
        importance: Importance.high,
      ),
    );
    await android?.createNotificationChannel(
      const AndroidNotificationChannel(
        'wcla_heritage_tips',
        'Heritage tips',
        description: 'Daily tips about Lahore’s walled city heritage.',
        importance: Importance.defaultImportance,
      ),
    );
  }

  Future<bool> _requestPermission() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final android =
          _notifications
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >();
      return await android?.requestNotificationsPermission() ?? false;
    }
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final ios =
          _notifications
              .resolvePlatformSpecificImplementation<
                IOSFlutterLocalNotificationsPlugin
              >();
      return await ios?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
    }
    throw UnsupportedError('Local reminders are supported on mobile devices.');
  }

  Future<void> _maybeShowWelcome(SharedPreferences preferences) async {
    if (preferences.getBool(_welcomeShownKey) ?? false) return;
    final permissionGranted = await _requestPermission();
    if (!permissionGranted) return;

    await _notifications.show(
      _welcomeId,
      'Welcome to WCLA',
      'Explore Lahore’s gates, monuments, bazaars and living heritage.',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'wcla_heritage_tips',
          'Heritage tips',
          channelDescription: 'Daily tips about Lahore’s walled city heritage.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
    await preferences.setBool(_welcomeShownKey, true);
  }

  Future<void> _scheduleChandniReminder() async {
    final now = timezone.TZDateTime.now(timezone.local);
    var reminder = timezone.TZDateTime(
      timezone.local,
      now.year,
      now.month,
      now.day,
      18,
    );
    while (reminder.weekday != DateTime.saturday || !reminder.isAfter(now)) {
      reminder = reminder.add(const Duration(days: 1));
    }

    await _notifications.zonedSchedule(
      _chandniReminderId,
      'Chandni Raatain',
      'Enjoy an evening of heritage and culture in Lahore.',
      reminder,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'wcla_event_reminders',
          'Event reminders',
          channelDescription: 'Optional reminders for WCLA cultural events.',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  Future<void> _scheduleDailyHeritageTip() async {
    final now = timezone.TZDateTime.now(timezone.local);
    var tipTime = timezone.TZDateTime(
      timezone.local,
      now.year,
      now.month,
      now.day,
      10,
    );
    if (!tipTime.isAfter(now)) {
      tipTime = tipTime.add(const Duration(days: 1));
    }

    const tips = [
      'Walk the Royal Trail and discover stories of Androon Lahore.',
      'Delhi Gate leads toward Wazir Khan Mosque and Shahi Hammam.',
      'Roshnai Gate is the only city gate that still keeps its original form.',
      'Explore traditional bazaars for spices, textiles and craft.',
      'Havelis of old Lahore still hold courtyards, halls and living history.',
    ];
    final tip = tips[now.day % tips.length];

    await _notifications.zonedSchedule(
      _dailyTipId,
      'Heritage tip',
      tip,
      tipTime,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'wcla_heritage_tips',
          'Heritage tips',
          channelDescription: 'Daily tips about Lahore’s walled city heritage.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }
}
