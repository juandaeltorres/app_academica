import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datos/base_datos.dart';
import '../dominio/bloque_horario.dart';
import '../dominio/evaluacion.dart';
import '../dominio/materia.dart';
import '../dominio/pensum.dart';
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

/// Bloques de horario de todas las materias (para la carga del ITM).
final todosLosBloquesProvider = StreamProvider<List<BloqueHorario>>((ref) {
  return ref.watch(baseDatosProvider).observarTodosLosBloques();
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

/// El pensum que viene con la app (D-010).
const rutaPensumIncluido = 'assets/pensums/pensum-itm-ingenieria-sistemas.json';

/// Importa el pensum incluido la primera vez que se abre la app (si la base
/// no tiene ninguno). Si el archivo no es válido, queda en error con un
/// [PensumInvalido] que Configuración muestra.
final importarPensumInicialProvider = FutureProvider<void>((ref) async {
  final db = ref.watch(baseDatosProvider);
  if (await db.hayPensum()) return;
  final texto = await rootBundle.loadString(rutaPensumIncluido);
  await db.importarPensum(leerPensumJson(texto));
});

/// El pensum activo; null si no hay ninguno.
final pensumActivoProvider = StreamProvider<Pensum?>((ref) {
  return ref.watch(baseDatosProvider).observarPensumActivo();
});

/// Materias de un pensum en el orden del archivo (el argumento es su id).
final materiasPensumProvider =
    StreamProvider.family<List<MateriaPensum>, int>((ref, pensumId) {
  return ref.watch(baseDatosProvider).observarMateriasPensum(pensumId);
});
