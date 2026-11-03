/// Lo que hay que hacer al abrir la app, antes de mostrar Inicio. Cada paso
/// es una función para poder probar [arrancar] sin el plugin ni la base.
class PasosArranque {
  const PasosArranque({
    required this.formatoFechas,
    required this.notificaciones,
    required this.baseDatos,
    required this.pensum,
    required this.avisos,
    this.limiteOpcional = const Duration(seconds: 5),
    this.alOmitir,
  });

  /// Nombres de días y meses en español (calendario de la Agenda).
  final Future<void> Function() formatoFechas;

  /// Zonas horarias y plugin de notificaciones (D-028). Opcional.
  final Future<void> Function() notificaciones;

  /// Abrir la base (y correr las migraciones). Si falla, la app no abre.
  final Future<void> Function() baseDatos;

  /// Importar el pensum incluido si la base no tiene ninguno. Opcional: si
  /// falla, Configuración muestra el error (como antes).
  final Future<void> Function() pensum;

  /// Primera resincronización de avisos (D-028). Opcional.
  final Future<void> Function() avisos;

  /// Tiempo máximo de cada paso opcional, para que un plugin colgado no
  /// deje la app atrapada en la pantalla de carga.
  final Duration limiteOpcional;

  /// Se llama con cada paso opcional que falla o se pasa del límite (para
  /// dejarlo en el registro).
  final void Function(PasoOmitido paso, Object error)? alOmitir;
}

/// Pasos opcionales que fallaron (la app abre igual).
enum PasoOmitido { notificaciones, pensum, avisos }

class ResultadoArranque {
  const ResultadoArranque(this.omitidos);

  final Set<PasoOmitido> omitidos;

  bool get completo => omitidos.isEmpty;
}

/// La app no puede abrir: se muestra [mensaje] y el botón "Reintentar".
class ArranqueFallido implements Exception {
  const ArranqueFallido(this.mensaje, this.causa);

  final String mensaje;
  final Object causa;

  @override
  String toString() => 'ArranqueFallido: $mensaje ($causa)';
}

const mensajeBaseDatos = 'No se pudieron abrir tus datos.';
const mensajeFechas = 'No se pudo preparar la app.';

/// Corre los pasos de [p]:
/// 1. Fechas, notificaciones y base de datos, en paralelo.
/// 2. El pensum (necesita la base).
/// 3. Los avisos (necesitan la base y las notificaciones); se omiten si las
///    notificaciones no se pudieron iniciar.
///
/// Solo bloquean la app las fechas y la base ([ArranqueFallido]); los pasos
/// opcionales que fallan o tardan más de [PasosArranque.limiteOpcional]
/// quedan en [ResultadoArranque.omitidos].
Future<ResultadoArranque> arrancar(PasosArranque p) async {
  final omitidos = <PasoOmitido>{};

  Future<void> opcional(PasoOmitido paso, Future<void> Function() f) async {
    try {
      await f().timeout(p.limiteOpcional);
    } catch (e) {
      omitidos.add(paso);
      p.alOmitir?.call(paso, e);
    }
  }

  Future<void> obligatorio(String mensaje, Future<void> Function() f) async {
    try {
      await f();
    } catch (e) {
      throw ArranqueFallido(mensaje, e);
    }
  }

  // Cada futuro maneja sus propios errores, así que Future.wait espera a
  // los tres aunque uno falle, y luego se relanza el primero obligatorio.
  final fechas = _capturar(() => obligatorio(mensajeFechas, p.formatoFechas));
  final base = _capturar(() => obligatorio(mensajeBaseDatos, p.baseDatos));
  final notif = opcional(PasoOmitido.notificaciones, p.notificaciones);
  final errores = await Future.wait([base, fechas]);
  await notif;
  for (final e in errores) {
    if (e != null) throw e;
  }

  await opcional(PasoOmitido.pensum, p.pensum);
  if (omitidos.contains(PasoOmitido.notificaciones)) {
    omitidos.add(PasoOmitido.avisos);
  } else {
    await opcional(PasoOmitido.avisos, p.avisos);
  }
  return ResultadoArranque(omitidos);
}

Future<ArranqueFallido?> _capturar(Future<void> Function() f) async {
  try {
    await f();
    return null;
  } on ArranqueFallido catch (e) {
    return e;
  }
}
