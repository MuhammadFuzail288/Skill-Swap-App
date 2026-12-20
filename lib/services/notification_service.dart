import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../models/skill_post.dart';

/// Our ONE device integration: local notifications that remind the user
/// of a planned skill swap session. Nothing here throws: if permission is
/// denied or scheduling fails, the methods just return false.
///
/// NOTE: flutter_local_notifications 20+ uses named parameters. If the
/// editor underlines a parameter name in red, hover over the call to see the
/// exact name and use it (only initialize, zonedSchedule and cancel are used).
class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const NotificationDetails _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'session_reminders',
      'Session reminders',
      channelDescription: 'Reminders for planned skill swap sessions',
      importance: Importance.high,
      priority: Priority.high,
    ),
  );

  /// Call once from main().
  static Future<void> init() async {
    tzdata.initializeTimeZones();
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );
    await _plugin.initialize(settings: settings);
  }

  /// Asks for the Android 13+ notification permission.
  /// Returns true if notifications are allowed.
  static Future<bool> _askPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final granted = await android?.requestNotificationsPermission();
    return granted ?? true;
  }

  /// Sets (or replaces) the reminder for a post at its session time.
  /// Returns false when no reminder could be set.
  static Future<bool> scheduleReminder(SkillPost post) async {
    await cancelReminder(post.id);

    final session = post.sessionDateTime;
    if (session == null || !session.isAfter(DateTime.now())) return false;

    try {
      if (!await _askPermission()) return false;

      // The instant in time is what matters for a one-time reminder.
      final when = tz.TZDateTime.from(session, tz.local);

      Future<void> schedule(AndroidScheduleMode mode) {
        return _plugin.zonedSchedule(
          id: post.id,
          title: 'Skill swap session',
          body: '${post.name}: ${post.offeredSkill} for ${post.wantedSkill}',
          scheduledDate: when,
          notificationDetails: _details,
          androidScheduleMode: mode,
        );
      }

      try {
        await schedule(AndroidScheduleMode.exactAllowWhileIdle);
      } catch (_) {
        // Exact alarms not allowed on this phone: use the inexact mode.
        await schedule(AndroidScheduleMode.inexactAllowWhileIdle);
      }
      return true;
    } catch (e) {
      debugPrint('Could not schedule reminder: $e');
      return false;
    }
  }

  /// Removes the reminder of a post (used on edit and delete).
  static Future<void> cancelReminder(int id) async {
    try {
      await _plugin.cancel(id: id);
    } catch (e) {
      debugPrint('Could not cancel reminder: $e');
    }
  }
}
