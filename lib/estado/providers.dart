import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datos/base_datos.dart';
import '../dominio/bloque_horario.dart';
import '../dominio/evaluacion.dart';
import '../dominio/materia.dart';
import '../dominio/perfil.dart';
import '../dominio/recordatorio.dart';
import '../dominio/semestre.dart';
import '../dominio/tarea_evento.dart';

/// Una sola base de datos para toda la app; se cierra si el provider se destruye.
final baseDatosProvider = Provider<BaseDatos>((ref) {
  final db = BaseDatos();
  ref.onDispose(db.close);
  return db;
});

/// Perfil y escala actuales. Cualquier pantalla que lo observe se
/// reconstruye sola cuando se guarda un cambio.
final configuracionProvider = StreamProvider<ConfiguracionUsuario>((ref) {
  return ref.watch(baseDatosProvider).observarConfiguracion();
});

/// Todos los semestres, del más reciente al más antiguo.
final semestresProvider = StreamProvider<List<Semestre>>((ref) {
  return ref.watch(baseDatosProvider).observarSemestres();
});

/// Materias de un semestre (el argumento es el id del semestre).
final materiasProvider =
    StreamProvider.family<List<Materia>, int>((ref, semestreId) {
  return ref.watch(baseDatosProvider).observarMaterias(semestreId);
});

/// Una materia por id; null si se eliminó.
final materiaProvider = StreamProvider.family<Materia?, int>((ref, id) {
  return ref.watch(baseDatosProvider).observarMateria(id);
});

/// Evaluaciones de una materia (el argumento es el id de la materia).
final evaluacionesProvider =
    StreamProvider.family<List<Evaluacion>, int>((ref, materiaId) {
  return ref.watch(baseDatosProvider).observarEvaluaciones(materiaId);
});

/// Bloques de horario de un semestre (el argumento es el id del semestre).
final bloquesSemestreProvider =
    StreamProvider.family<List<BloqueHorario>, int>((ref, semestreId) {
  return ref.watch(baseDatosProvider).observarBloquesDeSemestre(semestreId);
});

/// Bloques de horario de una materia (el argumento es el id de la materia).
final bloquesMateriaProvider =
    StreamProvider.family<List<BloqueHorario>, int>((ref, materiaId) {
  return ref.watch(baseDatosProvider).observarBloquesDeMateria(materiaId);
});

/// Materias de todos los semestres (para el promedio acumulado).
final todasLasMateriasProvider = StreamProvider<List<Materia>>((ref) {
  return ref.watch(baseDatosProvider).observarTodasLasMaterias();
});

/// Todas las tareas, por fecha y hora (sin filtrar por estado de materia).
final tareasProvider = StreamProvider<List<TareaEvento>>((ref) {
  return ref.watch(baseDatosProvider).observarTareas();
});

/// Recordatorios de Configuración.
final recordatoriosGlobalesProvider = StreamProvider<List<Recordatorio>>((ref) {
  return ref.watch(baseDatosProvider).observarRecordatoriosGlobales();
});

/// Recordatorios propios de una tarea (el argumento es el id de la tarea).
final recordatoriosTareaProvider =
    StreamProvider.family<List<Recordatorio>, int>((ref, tareaId) {
  return ref.watch(baseDatosProvider).observarRecordatoriosDeTarea(tareaId);
});

/// Recordatorios propios de una evaluación (el argumento es su id).
final recordatoriosEvaluacionProvider =
    StreamProvider.family<List<Recordatorio>, int>((ref, evaluacionId) {
  return ref
      .watch(baseDatosProvider)
      .observarRecordatoriosDeEvaluacion(evaluacionId);
});

/// Evaluaciones de todas las materias (para la Agenda y Hoy).
final todasLasEvaluacionesProvider = StreamProvider<List<Evaluacion>>((ref) {
  return ref.watch(baseDatosProvider).observarTodasLasEvaluaciones();
});
