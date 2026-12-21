import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// 100% offline local reminder scheduler using Android AlarmManager/WorkManager.
class ReminderService {
  ReminderService();

  static const int _dailyWorkoutNotificationId = 1001;
  static const int _dailyKegelNotificationId = 1002;
  static const String _channelId = 'rafiqat_daily_reminders';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    tz.initializeTimeZones();
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidInit);
    await _plugin.initialize(settings);
    _initialized = true;
  }

  Future<bool> requestPermissionIfNeeded() async {
    await initialize();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) return false;
    final granted = await android.requestNotificationsPermission();
    return granted ?? false;
  }

  Future<void> scheduleDailyReminders({
    required int hour,
    required int minute,
    required bool enabled,
    bool isEn = false,
  }) async {
    await initialize();
    if (!enabled) {
      await cancelAll();
      return;
    }

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        isEn ? 'Daily Workout Reminders' : 'تذكيرات التمارين اليومية',
        channelDescription: isEn
            ? 'Gentle offline reminders for daily pregnancy movement and Kegel practice.'
            : 'تذكيرات لطيفة لممارسة التمارين المنزلية وتمارين كيجل دون إنترنت.',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
    );

    final now = tz.TZDateTime.now(tz.local);
    var firstWorkout = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (firstWorkout.isBefore(now)) {
      firstWorkout = firstWorkout.add(const Duration(days: 1));
    }

    await _plugin.zonedSchedule(
      _dailyWorkoutNotificationId,
      isEn ? 'Time for gentle movement' : 'وقت الحركة اللطيفة اليوم',
      isEn
          ? 'A few calm minutes in Pregnancy Companion for your comfort today.'
          : 'دقائق هادئة من «رفيقة الحمل» لراحتكِ ونشاطكِ اليوم.',
      firstWorkout,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.wallClockTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );

    final kegelHour = (hour + 8) % 24;
    var firstKegel = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      kegelHour,
      minute,
    );
    if (firstKegel.isBefore(now)) {
      firstKegel = firstKegel.add(const Duration(days: 1));
    }

    await _plugin.zonedSchedule(
      _dailyKegelNotificationId,
      isEn ? 'Two minutes for your pelvic floor' : 'دقيقتان لقاع الحوض',
      isEn
          ? 'Breathe deeply and give your pelvic floor a gentle lift & release round.'
          : 'تنفسي بعمق وامنحي عضلات قاع الحوض جولة تقوية وإرخاء لطيفة.',
      firstKegel,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.wallClockTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> cancelAll() async {
    await initialize();
    await _plugin.cancel(_dailyWorkoutNotificationId);
    await _plugin.cancel(_dailyKegelNotificationId);
  }
}
