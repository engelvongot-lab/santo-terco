import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Lembrete diário para rezar o terço. Disponível só no Android: no Windows
/// o sistema não repete notificações agendadas de apps fora da loja, e na web
/// (iPhone) não há como agendar sem um servidor.
class ReminderService {
  static const int _id = 1;
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<void> _init() async {
    if (_ready) return;
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('America/Sao_Paulo'));
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_rosary'),
      ),
    );
    _ready = true;
  }

  /// Agenda (ou reagenda) o lembrete. Retorna falso se o usuário negar a
  /// permissão de notificações.
  static Future<bool> scheduleDaily(int hour, int minute) async {
    if (!isSupported) return false;
    await _init();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final granted = await android?.requestNotificationsPermission() ?? true;
    if (!granted) return false;

    final now = tz.TZDateTime.now(tz.local);
    var next = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (!next.isAfter(now)) next = next.add(const Duration(days: 1));

    await _plugin.zonedSchedule(
      id: _id,
      title: 'Santo Terço',
      body: 'Está na hora de rezar o terço.',
      scheduledDate: next,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'lembrete_diario',
          'Lembrete diário',
          channelDescription: 'Lembrete para rezar o terço',
        ),
      ),
      // Sem alarme exato: não exige permissão especial e pode atrasar
      // alguns minutos, o que basta para um lembrete.
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
    return true;
  }

  static Future<void> cancel() async {
    if (!isSupported) return;
    await _init();
    await _plugin.cancel(id: _id);
  }
}
