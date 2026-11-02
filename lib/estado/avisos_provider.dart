import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/agenda.dart';
import '../dominio/avisos.dart';
import '../dominio/recordatorio.dart';
import '../servicios/notificaciones.dart';
import 'agenda_provider.dart';
import 'providers.dart';

/// El servicio de notificaciones (uno para toda la app).
final notificacionesProvider =
    Provider<Notificaciones>((ref) => Notificaciones.instancia);

/// Todos los recordatorios: globales y propios de cada evento.
final todosLosRecordatoriosProvider =
    StreamProvider<List<Recordatorio>>((ref) {
  return ref.watch(baseDatosProvider).observarTodosLosRecordatorios();
});

/// Los avisos que deben estar programados ahora mismo. Se recalcula solo
/// cuando cambia una tarea, una evaluación, una materia o un recordatorio;
/// null mientras carga. Quien lo observa (Inicio) se los pasa al servicio.
final planAvisosProvider = Provider<List<Aviso>?>((ref) {
  final agenda = ref.watch(agendaProvider);
  final recordatorios = ref.watch(todosLosRecordatoriosProvider);
  if ((agenda, recordatorios)
      case (
        AsyncData<List<ItemAgenda>>(value: final items),
        AsyncData<List<Recordatorio>>(value: final r),
      )) {
    return planificarAvisos(items, r, DateTime.now());
  }
  return null;
});
