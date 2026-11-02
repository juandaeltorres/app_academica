import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import '../dominio/agenda.dart';
import '../dominio/evaluacion.dart';
import '../dominio/materia.dart';
import '../dominio/tarea_evento.dart';
import 'providers.dart';

/// Los ítems visibles de la Agenda (tareas y evaluaciones con fecha), ya
/// filtrados (D-014) y ordenados. Usa las materias de TODOS los semestres:
/// una tarea puede ser de una materia de otro semestre (y entonces no
/// aparece si esa materia ya se cerró).
final agendaProvider = Provider<AsyncValue<List<ItemAgenda>>>((ref) {
  final tareas = ref.watch(tareasProvider);
  final evaluaciones = ref.watch(todasLasEvaluacionesProvider);
  final materias = ref.watch(todasLasMateriasProvider);
  for (final v in <AsyncValue<Object>>[tareas, evaluaciones, materias]) {
    if (v case AsyncError(:final error, :final stackTrace)) {
      return AsyncError(error, stackTrace);
    }
  }
  if ((tareas, evaluaciones, materias)
      case (
        AsyncData<List<TareaEvento>>(value: final t),
        AsyncData<List<Evaluacion>>(value: final e),
        AsyncData<List<Materia>>(value: final m),
      )) {
    return AsyncData(itemsAgenda(t, m, evaluaciones: e));
  }
  return const AsyncLoading();
});

enum VistaAgenda { lista, calendario }

/// Lista o calendario. En un provider para que se conserve al cambiar de
/// pestaña y volver.
class VistaAgendaActual extends Notifier<VistaAgenda> {
  @override
  VistaAgenda build() => VistaAgenda.lista;

  void elegir(VistaAgenda v) => state = v;
}

final vistaAgendaProvider =
    NotifierProvider<VistaAgendaActual, VistaAgenda>(VistaAgendaActual.new);

/// Día elegido en el calendario; empieza en hoy.
class DiaAgenda extends Notifier<DateTime> {
  @override
  DateTime build() => soloDia(DateTime.now());

  void elegir(DateTime dia) => state = soloDia(dia);

  void hoy() => state = soloDia(DateTime.now());
}

final diaAgendaProvider = NotifierProvider<DiaAgenda, DateTime>(DiaAgenda.new);

/// Mes, dos semanas o semana.
class FormatoAgenda extends Notifier<CalendarFormat> {
  @override
  CalendarFormat build() => CalendarFormat.month;

  void elegir(CalendarFormat f) => state = f;
}

final formatoAgendaProvider =
    NotifierProvider<FormatoAgenda, CalendarFormat>(FormatoAgenda.new);
