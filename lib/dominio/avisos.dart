import 'agenda.dart';
import 'bloque_horario.dart';
import 'formato_fecha.dart';
import 'recordatorio.dart';

/// Una notificación lista para programar.
typedef Aviso = ({
  int id,
  DateTime momento,
  String titulo,
  String cuerpo,
});

/// Cuántos avisos se programan como máximo (los más cercanos). Algunos
/// celulares fallan si una app pasa de 500 alarmas; los siguientes se
/// programan en la próxima resincronización.
const int maxAvisosProgramados = 60;

/// Cuándo sale [r] para un evento del día [fecha] a la [hora] (minutos desde
/// medianoche). null si no aplica: "N min antes" sin hora del evento.
/// Se arma con el constructor de DateTime (no sumando duraciones) para
/// que un cambio de horario no corra la hora.
DateTime? momentoDelAviso(Recordatorio r, DateTime fecha, int? hora) {
  switch (r.clase) {
    case ClaseRecordatorio.antesDeLaHora:
      if (hora == null) return null;
      // DateTime acepta minutos negativos o > 59 y los normaliza.
      return DateTime(fecha.year, fecha.month, fecha.day, 0, hora - r.cantidad);
    case ClaseRecordatorio.diasAntesALaHora:
      final h = r.hora ?? 0;
      return DateTime(
          fecha.year, fecha.month, fecha.day - r.cantidad, h ~/ 60, h % 60);
  }
}

/// Ids de notificación: estables y sin choques entre tareas y evaluaciones.
/// Caben en 32 bits (lo que exige Android). [k] es la posición del
/// recordatorio en su lista (máximo [maxRecordatorios]).
int idAvisoTarea(int tareaId, int k) => tareaId * 10 + k;
int idAvisoEvaluacion(int evaluacionId, int k) =>
    1000000000 + evaluacionId * 10 + k;

/// "Hoy a las 14:00", "Mañana", "Jueves 5 de noviembre a las 8:00",
/// visto desde el día del aviso [desde].
String cuandoEs(DateTime fecha, int? hora, DateTime desde) {
  final larga = formatearFechaLarga(fecha);
  final dia = switch (diasHasta(desde, fecha)) {
    0 => 'Hoy',
    1 => 'Mañana',
    _ => '${larga[0].toUpperCase()}${larga.substring(1)}',
  };
  return hora == null ? dia : '$dia a las ${formatearHora(hora)}';
}

/// Título y cuerpo de la notificación de [i] que sale en [momento].
({String titulo, String cuerpo}) textoAviso(ItemAgenda i, DateTime momento) {
  final titulo = switch (i) {
    ItemTarea(:final tarea) => '${tarea.tipo.etiqueta}: ${i.titulo}',
    ItemEvaluacion() => 'Evaluación: ${i.titulo}',
  };
  final cuerpo = [
    if (i.materia != null) i.materia!.nombre,
    cuandoEs(i.fecha, i.hora, momento),
  ].join(' · ');
  return (titulo: titulo, cuerpo: cuerpo);
}

/// Qué avisos programar, del más cercano al más lejano (máximo [max]).
/// [items] ya viene filtrado por la Agenda (D-014: nada de materias
/// canceladas o cerradas). Reglas:
/// - Lo hecho (tarea marcada, evaluación con nota) no genera avisos.
/// - Cada ítem usa sus recordatorios según su modo (D-026).
/// - "N min antes" no sale si el ítem no tiene hora.
/// - Un momento que ya pasó (o es justo [ahora]) no sale.
/// - Dos recordatorios del mismo ítem en el mismo minuto: sale uno.
List<Aviso> planificarAvisos(
  Iterable<ItemAgenda> items,
  Iterable<Recordatorio> recordatorios,
  DateTime ahora, {
  int max = maxAvisosProgramados,
}) {
  final globales = <Recordatorio>[];
  final deTarea = <int, List<Recordatorio>>{};
  final deEvaluacion = <int, List<Recordatorio>>{};
  for (final r in recordatorios) {
    if (r.tareaId case final id?) {
      (deTarea[id] ??= []).add(r);
    } else if (r.evaluacionId case final id?) {
      (deEvaluacion[id] ??= []).add(r);
    } else {
      globales.add(r);
    }
  }

  final avisos = <Aviso>[];
  for (final i in items) {
    if (i.hecho) continue;
    final (modo, propios, idDe) = switch (i) {
      ItemTarea(:final tarea) => (
          tarea.avisos,
          deTarea[tarea.id] ?? const <Recordatorio>[],
          (int k) => idAvisoTarea(tarea.id ?? 0, k),
        ),
      ItemEvaluacion(:final evaluacion) => (
          evaluacion.avisos,
          deEvaluacion[evaluacion.id] ?? const <Recordatorio>[],
          (int k) => idAvisoEvaluacion(evaluacion.id ?? 0, k),
        ),
    };
    final efectivos =
        recordatoriosEfectivos(modo, globales: globales, propios: propios);
    final vistos = <DateTime>{};
    for (final (k, r) in efectivos.indexed) {
      final m = momentoDelAviso(r, i.fecha, i.hora);
      if (m == null || !m.isAfter(ahora) || !vistos.add(m)) continue;
      final texto = textoAviso(i, m);
      avisos.add((
        id: idDe(k),
        momento: m,
        titulo: texto.titulo,
        cuerpo: texto.cuerpo,
      ));
    }
  }
  avisos.sort((a, b) {
    final c = a.momento.compareTo(b.momento);
    return c != 0 ? c : a.id.compareTo(b.id);
  });
  return avisos.take(max).toList();
}

/// Con qué empieza la lista de "Propios" en un formulario: los que el
/// evento ya tiene guardados o, si no tiene, una copia de los globales
/// (para solo ajustar lo que cambia, D-026).
List<Recordatorio> propiosIniciales(
  List<Recordatorio> guardados,
  List<Recordatorio> globales,
) =>
    guardados.isNotEmpty
        ? List.of(guardados)
        : [for (final g in globales) g.copiaPara()];

/// Los recordatorios de [efectivos] que no van a sonar porque son "antes de
/// la hora" y el evento no tiene [hora]. Vacío si tiene hora.
List<Recordatorio> avisosQueNoSaldran(
  List<Recordatorio> efectivos,
  int? hora,
) =>
    hora != null
        ? const []
        : efectivos
            .where((r) => r.clase == ClaseRecordatorio.antesDeLaHora)
            .toList();

/// Unidades del formulario de "N … antes de la hora".
enum UnidadAntes {
  minutos('min', 1),
  horas('horas', 60),
  dias('días', minutosPorDia);

  const UnidadAntes(this.etiqueta, this.factor);
  final String etiqueta;

  /// Minutos que vale una unidad.
  final int factor;
}

/// 90 → (90, minutos); 120 → (2, horas); 2880 → (2, días); 0 → (0, minutos).
(int, UnidadAntes) descomponerMinutos(int minutos) {
  if (minutos > 0 && minutos % minutosPorDia == 0) {
    return (minutos ~/ minutosPorDia, UnidadAntes.dias);
  }
  if (minutos > 0 && minutos % 60 == 0) {
    return (minutos ~/ 60, UnidadAntes.horas);
  }
  return (minutos, UnidadAntes.minutos);
}
