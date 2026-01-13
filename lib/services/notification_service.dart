import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:timezone/data/latest.dart" as tz;
import "package:timezone/timezone.dart" as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
  const AndroidInitializationSettings initializationSettingsAndroid = 
      AndroidInitializationSettings("@mipmap/ic_launcher");
  
  const InitializationSettings settings = 
      InitializationSettings(android: initializationSettingsAndroid);

  await _notificationsPlugin.initialize(settings);

  // ADD THIS BLOCK: It forces the phone to recognize your "med_channel"
  await _notificationsPlugin
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(const AndroidNotificationChannel(
        'med_channel', // MUST match the ID in your scheduleNotification function
        'Medicine Alarms',
        description: 'Channel for Medicine Reminders',
        importance: Importance.max,
        playSound: true,
      ));

  tz.initializeTimeZones(); 
}

  //func to schedule notifications.
  static Future<void> scheduleNotification(int id, String title, String body, DateTime scheduledTime) async {
    await _notificationsPlugin.zonedSchedule(id, title, body, tz.TZDateTime.from(scheduledTime, tz.local),
    const NotificationDetails(android: AndroidNotificationDetails("med_channel", "Medicine Alarms", importance: Importance.max, priority: Priority.high),
    ),
    androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }
}