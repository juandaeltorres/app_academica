import 'bloque_horario.dart';
import 'evaluacion.dart';
import 'formato_fecha.dart';
import 'materia.dart';
import 'tarea_evento.dart';

/// Algo que se muestra en la Agenda: una tarea o una evaluación con fecha.
/// La fecha de una evaluación sale solo de la Evaluacion (D-025).
sealed class ItemAgenda {
  const ItemAgenda();

  String get titulo;

  /// Solo el día.
  DateTime get fecha;

  /// Minutos desde medianoche; null = sin hora.
  int? get hora;

  /// null = sin materia.
  Materia? get materia;
  bool get hecho;
}

final class ItemTarea extends ItemAgenda {
  const ItemTarea(this.tarea, this.materia);

  final TareaEvento tarea;

  @override
  final Materia? materia;

  @override
  String get titulo => tarea.titulo;

  @override
  DateTime get fecha => soloDia(tarea.fecha);

  @override
  int? get hora => tarea.hora;

  @override
  bool get hecho => tarea.hecha;
}

/// Una evaluación con fecha. Está hecha cuando tiene nota; una compuesta,
/// cuando todas sus sub-evaluaciones la tienen.
final class ItemEvaluacion extends ItemAgenda {
  const ItemEvaluacion(
    this.evaluacion,
    this.materia, {
    this.padre,
    this.hijas = const [],
  });

  final Evaluacion evaluacion;

  @override
  final Materia materia;

  /// La evaluación compuesta a la que pertenece, si es una sub-evaluación.
  final Evaluacion? padre;

  /// Sus sub-evaluaciones, si es compuesta.
  final List<Evaluacion> hijas;

  /// "Parcial 1" o, si es sub-evaluación, "Quiz 1 (Seguimiento)".
  @override
  String get titulo {
    final p = padre;
    return p == null
        ? evaluacion.nombre
        : '${evaluacion.nombre} (${p.nombre})';
  }

  @override
  DateTime get fecha => soloDia(evaluacion.fecha!);

  @override
  int? get hora => evaluacion.hora;

  @override
  bool get hecho => hijas.isEmpty
      ? evaluacion.nota != null
      : hijas.every((h) => h.nota != null);
}

/// Mismo año, mes y día (sin importar la hora ni si es UTC: el
/// calendario entrega los días en UTC).
bool mismoDia(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Un número por día, para indexar: 2026-11-05 → 20261105.
int claveDia(DateTime f) => f.year * 10000 + f.month * 100 + f.day;

/// Las tareas sin materia siempre aparecen; las de una materia, solo si
/// está en curso (D-014). Si la materia no está en [materias], no aparece.
bool apareceEnAgenda(int? materiaId, Map<int, Materia> materias) {
  if (materiaId == null) return true;
  return materias[materiaId]?.estado == EstadoMateria.enCurso;
}

/// Orden de la Agenda: por día; dentro del día, primero lo que tiene hora
/// (por hora) y después lo que no tiene; a igualdad, por título.
int compararItems(ItemAgenda a, ItemAgenda b) {
  final porDia = claveDia(a.fecha).compareTo(claveDia(b.fecha));
  if (porDia != 0) return porDia;
  final ha = a.hora, hb = b.hora;
  if (ha != null && hb == null) return -1;
  if (ha == null && hb != null) return 1;
  if (ha != null && hb != null && ha != hb) return ha.compareTo(hb);
  return a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase());
}

/// Los ítems visibles de la Agenda, unidos con su materia y ordenados:
/// las tareas y las evaluaciones que tienen fecha.
List<ItemAgenda> itemsAgenda(
  Iterable<TareaEvento> tareas,
  Iterable<Materia> materias, {
  Iterable<Evaluacion> evaluaciones = const [],
}) {
  final porId = {
    for (final m in materias)
      if (m.id != null) m.id!: m,
  };
  final todas = evaluaciones.toList();
  final evaluacionPorId = {
    for (final e in todas)
      if (e.id != null) e.id!: e,
  };
  final items = <ItemAgenda>[
    for (final t in tareas)
      if (apareceEnAgenda(t.materiaId, porId))
        ItemTarea(t, t.materiaId == null ? null : porId[t.materiaId]),
    for (final e in todas)
      if (e.fecha != null && apareceEnAgenda(e.materiaId, porId))
        ItemEvaluacion(
          e,
          porId[e.materiaId]!,
          padre: e.padreId == null ? null : evaluacionPorId[e.padreId],
          hijas: e.id == null ? const [] : hijasDe(todas, e.id!),
        ),
  ];
  items.sort(compararItems);
  return items;
}

/// Lo que cae en [fecha], en el orden de la Agenda.
List<ItemAgenda> itemsDelDia(Iterable<ItemAgenda> items, DateTime fecha) =>
    items.where((i) => mismoDia(i.fecha, fecha)).toList()
      ..sort(compararItems);

/// Los ítems agrupados por [claveDia], cada lista en el orden de la Agenda.
/// Es lo que consulta el calendario para cada casilla.
Map<int, List<ItemAgenda>> indexarPorDia(Iterable<ItemAgenda> items) {
  final mapa = <int, List<ItemAgenda>>{};
  for (final i in items) {
    (mapa[claveDia(i.fecha)] ??= []).add(i);
  }
  for (final lista in mapa.values) {
    lista.sort(compararItems);
  }
  return mapa;
}

bool _diaPasado(ItemAgenda i, DateTime hoy) => diasHasta(hoy, i.fecha) < 0;

/// Tarea pendiente de un día anterior a [hoy].
bool estaAtrasado(ItemAgenda i, DateTime hoy) =>
    i is ItemTarea && !i.hecho && _diaPasado(i, hoy);

/// Evaluación de un día anterior a [hoy] que aún no tiene nota. No es un
/// trabajo atrasado: falta registrar la nota.
bool faltaNota(ItemAgenda i, DateTime hoy) =>
    i is ItemEvaluacion && !i.hecho && _diaPasado(i, hoy);

typedef GrupoDia = ({DateTime dia, List<ItemAgenda> items});

typedef ListaAgenda = ({
  List<ItemAgenda> atrasadas,
  List<ItemAgenda> sinNota,
  List<GrupoDia> proximas,
  List<ItemAgenda> hechas,
});

/// La vista de lista: tareas atrasadas arriba, luego las evaluaciones
/// pasadas sin nota, después lo pendiente de hoy en adelante agrupado por
/// día, y al final lo hecho (lo más reciente primero).
ListaAgenda agruparLista(Iterable<ItemAgenda> items, DateTime hoy) {
  final ordenados = items.toList()..sort(compararItems);
  final atrasadas = <ItemAgenda>[];
  final sinNota = <ItemAgenda>[];
  final proximas = <GrupoDia>[];
  final hechas = <ItemAgenda>[];
  for (final i in ordenados) {
    if (i.hecho) {
      hechas.add(i);
    } else if (estaAtrasado(i, hoy)) {
      atrasadas.add(i);
    } else if (faltaNota(i, hoy)) {
      sinNota.add(i);
    } else if (proximas.isNotEmpty && mismoDia(proximas.last.dia, i.fecha)) {
      proximas.last.items.add(i);
    } else {
      proximas.add((dia: i.fecha, items: [i]));
    }
  }
  return (
    atrasadas: atrasadas,
    sinNota: sinNota,
    proximas: proximas,
    hechas: hechas.reversed.toList(),
  );
}

/// Máximo de puntos que se dibujan en una casilla del calendario.
const int maxPuntosDia = 3;

typedef MarcasDia = ({
  /// Un color por punto (ARGB); null = sin materia (color del tema).
  List<int?> colores,

  /// Cuántos ítems no caben en los puntos (se muestra "+").
  int extra,

  /// Hay alguna tarea atrasada ese día (borde rojo).
  bool atrasado,

  /// Todo lo del día está hecho (puntos atenuados).
  bool todoHecho,
});

/// Qué se dibuja en la casilla de un día con [delDia] (sus ítems).
/// Las pendientes van primero en los puntos.
MarcasDia marcasDelDia(List<ItemAgenda> delDia, DateTime hoy) {
  final orden = [
    ...delDia.where((i) => !i.hecho),
    ...delDia.where((i) => i.hecho),
  ];
  return (
    colores: [for (final i in orden.take(maxPuntosDia)) i.materia?.color],
    extra: orden.length > maxPuntosDia ? orden.length - maxPuntosDia : 0,
    atrasado: delDia.any((i) => estaAtrasado(i, hoy)),
    todoHecho: delDia.isNotEmpty && delDia.every((i) => i.hecho),
  );
}

/// Días de [hoy] a [dia]: 0 = hoy, 1 = mañana, -1 = ayer. Redondea las
/// horas por si algún día hay cambio de horario.
int diasHasta(DateTime hoy, DateTime dia) =>
    (soloDia(dia).difference(soloDia(hoy)).inHours / 24).round();

/// "Hoy · lunes 2 de noviembre", "Mañana · …", "Ayer · …" o
/// "Jueves 5 de noviembre".
String etiquetaDia(DateTime dia, DateTime hoy) {
  final larga = formatearFechaLarga(dia);
  return switch (diasHasta(hoy, dia)) {
    0 => 'Hoy · $larga',
    1 => 'Mañana · $larga',
    -1 => 'Ayer · $larga',
    _ => '${larga[0].toUpperCase()}${larga.substring(1)}',
  };
}

/// "Hoy", "Mañana", "Ayer", el nombre del día si cae en los próximos 6
/// días ("Jueves") o la fecha corta ("30 oct 2026").
String etiquetaCorta(DateTime dia, DateTime hoy) {
  final d = diasHasta(hoy, dia);
  return switch (d) {
    0 => 'Hoy',
    1 => 'Mañana',
    -1 => 'Ayer',
    > 1 && < 7 => nombreDia(dia.weekday),
    _ => formatearFecha(dia),
  };
}

/// Lo pendiente de hoy y los [dias] − 1 días siguientes (por defecto, una
/// semana contando hoy), en el orden de la Agenda. No incluye lo hecho ni
/// lo de días pasados (atrasadas y evaluaciones sin nota van aparte).
List<ItemAgenda> proximosDias(
  Iterable<ItemAgenda> items,
  DateTime hoy, {
  int dias = 7,
}) {
  return items.where((i) {
    final d = diasHasta(hoy, i.fecha);
    return !i.hecho && d >= 0 && d < dias;
  }).toList()
    ..sort(compararItems);
}

/// "1 tarea atrasada", "3 tareas atrasadas".
String textoAtrasadas(int n) =>
    n == 1 ? '1 tarea atrasada' : '$n tareas atrasadas';

/// "1 evaluación sin nota registrada", "2 evaluaciones sin nota registrada".
String textoSinNota(int n) => n == 1
    ? '1 evaluación sin nota registrada'
    : '$n evaluaciones sin nota registrada';

/// "Entrega · Cálculo · 14:00" o "Evaluación · Cálculo · 30 % · 8:00";
/// omite lo que no haya.
String detalleItem(ItemAgenda i) {
  final hora = i.hora;
  final porcentaje = switch (i) {
    ItemEvaluacion(:final evaluacion, padre: null) => evaluacion.porcentaje,
    _ => null,
  };
  return [
    switch (i) {
      ItemTarea(:final tarea) => tarea.tipo.etiqueta,
      ItemEvaluacion() => 'Evaluación',
    },
    if (i.materia != null) i.materia!.nombre,
    if (porcentaje != null) formatearPorcentaje(porcentaje),
    if (hora != null) formatearHora(hora),
  ].join(' · ');
}
