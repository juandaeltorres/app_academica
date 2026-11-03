import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../dominio/avisos.dart';

/// Envoltorio de `flutter_local_notifications`. Es lo único de la app que
/// habla con el plugin: inicializa, pide permisos y reprograma los avisos.
/// Qué avisos salen lo decide [planificarAvisos] (pura y con pruebas).
class Notificaciones {
  Notificaciones._();

  static final instancia = Notificaciones._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _listo = false;

  /// Se emite cada vez que el usuario toca un aviso con la app abierta.
  final _toques = StreamController<void>.broadcast();
  Stream<void> get toques => _toques.stream;

  /// true si la app se abrió porque se tocó un aviso (con la app cerrada).
  bool abiertaDesdeAviso = false;

  /// El último plan recibido, para volver a programarlo si cambian los
  /// permisos (por ejemplo, al activar las alarmas exactas).
  List<Aviso> _ultimoPlan = const [];

  /// Las reprogramaciones van en fila: si llegan dos cambios seguidos, la
  /// segunda espera a que termine la primera.
  Future<void> _fila = Future.value();

  /// El canal de Android: el usuario lo ve en los ajustes de notificaciones
  /// de la app y puede silenciarlo por separado.
  static const _detalles = NotificationDetails(
    android: AndroidNotificationDetails(
      'recordatorios',
      'Recordatorios',
      channelDescription: 'Avisos de tareas y evaluaciones',
      importance: Importance.high,
      priority: Priority.high,
    ),
  );

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  Future<void>? _inicio;

  /// Se llama al abrir la app, desde la pantalla de carga (`arranqueProvider`).
  /// Varias llamadas comparten la misma inicialización (por ejemplo, si la
  /// carga se cansó de esperar y la sigue en segundo plano, o al tocar
  /// "Reintentar"); si falla, la siguiente llamada lo intenta de nuevo.
  Future<void> inicializar() {
    return _inicio ??= _inicializar().catchError((Object e) {
      _inicio = null;
      throw e;
    });
  }

  Future<void> _inicializar() async {
    // Las zonas horarias: los avisos se programan con TZDateTime, que
    // sabe en qué zona está la hora (y sus cambios de horario).
    tz.initializeTimeZones();
    try {
      final zona = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zona.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('America/Bogota'));
    }

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: (_) => _toques.add(null),
    );
    final lanzamiento = await _plugin.getNotificationAppLaunchDetails();
    abiertaDesdeAviso = lanzamiento?.didNotificationLaunchApp ?? false;
    _listo = true;
  }

  /// ¿Puede la app mostrar notificaciones? (Android 13+ pide permiso.)
  Future<bool> permitidas() async =>
      await _android?.areNotificationsEnabled() ?? true;

  /// Muestra el diálogo del sistema. Si el usuario ya lo negó dos veces,
  /// Android no lo muestra y devuelve false.
  Future<bool> pedirPermiso() async =>
      await _android?.requestNotificationsPermission() ?? false;

  /// ¿Se pueden programar alarmas exactas? (En Android 14 vienen apagadas.)
  Future<bool> exactasPermitidas() async =>
      await _android?.canScheduleExactNotifications() ?? true;

  /// Abre el ajuste de Android "Alarmas y recordatorios" de la app.
  Future<void> pedirExactas() async {
    await _android?.requestExactAlarmsPermission();
  }

  /// Deja programados exactamente los avisos de [plan]: cancela los
  /// pendientes que ya no están y programa los demás.
  Future<void> reprogramar(List<Aviso> plan) {
    _ultimoPlan = plan;
    return _fila = _fila.then((_) => _reprogramar(plan)).catchError((_) {});
  }

  /// Vuelve a programar el último plan (al cambiar los permisos).
  Future<void> refrescar() => reprogramar(_ultimoPlan);

  Future<void> _reprogramar(List<Aviso> plan) async {
    if (!_listo) return;
    // Solo los pendientes: las notificaciones ya mostradas se quedan.
    for (final p in await _plugin.pendingNotificationRequests()) {
      await _plugin.cancel(id: p.id);
    }
    final exactas = await exactasPermitidas();
    final ahora = DateTime.now();
    for (final a in plan) {
      if (!a.momento.isAfter(ahora)) continue;
      final cuando = tz.TZDateTime.from(a.momento, tz.local);
      try {
        await _programar(a, cuando, exactas);
      } catch (_) {
        // Si el permiso de exactas se revocó en medio, va inexacta.
        if (exactas) await _programar(a, cuando, false);
      }
    }
  }

  Future<void> _programar(Aviso a, tz.TZDateTime cuando, bool exacta) {
    return _plugin.zonedSchedule(
      id: a.id,
      scheduledDate: cuando,
      notificationDetails: _detalles,
      androidScheduleMode: exacta
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
      title: a.titulo,
      body: a.cuerpo,
    );
  }
}
