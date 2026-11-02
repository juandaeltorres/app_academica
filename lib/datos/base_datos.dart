import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../dominio/bloque_horario.dart';
import '../dominio/configuracion_escala.dart';
import '../dominio/evaluacion.dart';
import '../dominio/horario.dart';
import '../dominio/materia.dart';
import '../dominio/perfil.dart';
import '../dominio/recordatorio.dart';
import '../dominio/redondeo.dart';
import '../dominio/semestre.dart';
import '../dominio/tarea_evento.dart';

// Lo genera `dart run build_runner build`. No se edita a mano.
part 'base_datos.g.dart';

/// Una sola fila (id = 1) con el perfil y la escala de notas.
/// Las notas de la escala van en centésimas (300 = 3.0).
@DataClassName('PerfilFila')
class Perfiles extends Table {
  IntColumn get id => integer()();
  TextColumn get nombre => text()();
  TextColumn get institucion => text()();
  TextColumn get programa => text()();
  IntColumn get notaMinima => integer()();
  IntColumn get notaMaxima => integer()();
  IntColumn get notaAprobatoria => integer()();
  IntColumn get decimales => integer()();
  TextColumn get modoRedondeo => textEnum<ModoRedondeo>()();
  BoolColumn get redondearIntermedias => boolean()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SemestreFila')
class Semestres extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  DateTimeColumn get fechaInicio => dateTime().nullable()();
  DateTimeColumn get fechaFin => dateTime().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(false))();
}

@DataClassName('MateriaFila')
class Materias extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semestreId => integer()
      .references(Semestres, #id, onDelete: KeyAction.cascade)();
  TextColumn get nombre => text()();
  TextColumn get docente => text().withDefault(const Constant(''))();
  IntColumn get creditos => integer()();
  IntColumn get color => integer()();
  TextColumn get estado => textEnum<EstadoMateria>()();
  DateTimeColumn get fechaCancelacion => dateTime().nullable()();

  /// En centésimas; solo en materias aprobadas o reprobadas.
  IntColumn get notaFinal => integer().nullable()();
}

@DataClassName('EvaluacionFila')
class Evaluaciones extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get materiaId => integer()
      .references(Materias, #id, onDelete: KeyAction.cascade)();

  /// Evaluación compuesta a la que pertenece; null en el primer nivel.
  IntColumn get padreId => integer().nullable()();
  TextColumn get nombre => text()();

  /// En centésimas de % (30 % = 3000).
  IntColumn get porcentaje => integer().nullable()();

  /// En centésimas (3.5 = 350).
  IntColumn get nota => integer().nullable()();
  DateTimeColumn get fecha => dateTime().nullable()();
  IntColumn get notaSupuesta => integer().nullable()();

  /// Minutos desde medianoche; null = sin hora (esquema 5).
  IntColumn get hora => integer().nullable()();

  /// Modo de avisos (esquema 5). Solo lo cambia `fijarModoAvisos`.
  TextColumn get avisos => textEnum<ModoAvisos>()
      .withDefault(const Constant('global'))();
}

/// Una clase semanal de una materia. Se borra sola si se borra la materia.
/// Día 1 = lunes … 7 = domingo; horas en minutos desde medianoche.
@DataClassName('BloqueFila')
class BloquesHorario extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get materiaId => integer()
      .references(Materias, #id, onDelete: KeyAction.cascade)();
  IntColumn get dia => integer()();
  IntColumn get inicio => integer()();
  IntColumn get fin => integer()();
  TextColumn get salon => text().withDefault(const Constant(''))();
}

/// Tarea, entrega, quiz u otro evento propio. La materia es opcional;
/// si se borra la materia, se borran sus tareas.
@DataClassName('TareaFila')
class TareasEventos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get materiaId => integer()
      .nullable()
      .references(Materias, #id, onDelete: KeyAction.cascade)();
  TextColumn get titulo => text()();
  TextColumn get descripcion => text().withDefault(const Constant(''))();

  /// Solo el día.
  DateTimeColumn get fecha => dateTime()();

  /// Minutos desde medianoche; null = sin hora.
  IntColumn get hora => integer().nullable()();
  TextColumn get tipo => textEnum<TipoTarea>()();
  TextColumn get estado => textEnum<EstadoTarea>()();

  /// Solo lo cambia `fijarModoAvisos`.
  TextColumn get avisos => textEnum<ModoAvisos>()
      .withDefault(const Constant('global'))();
}

/// Recordatorios globales (sin tarea ni evaluación) y propios de un evento
/// (con una de las dos). Los propios se borran con su evento.
@DataClassName('RecordatorioFila')
class Recordatorios extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get tareaId => integer()
      .nullable()
      .references(TareasEventos, #id, onDelete: KeyAction.cascade)();
  IntColumn get evaluacionId => integer()
      .nullable()
      .references(Evaluaciones, #id, onDelete: KeyAction.cascade)();
  TextColumn get clase => textEnum<ClaseRecordatorio>()();

  /// Minutos antes o días antes, según la clase.
  IntColumn get cantidad => integer()();

  /// Minutos desde medianoche; solo en "días antes, a una hora".
  IntColumn get hora => integer().nullable()();

  /// Un recordatorio no puede ser de una tarea y de una evaluación a la vez.
  @override
  List<String> get customConstraints =>
      ['CHECK (tarea_id IS NULL OR evaluacion_id IS NULL)'];
}

@DriftDatabase(tables: [
  Perfiles,
  Semestres,
  Materias,
  Evaluaciones,
  BloquesHorario,
  TareasEventos,
  Recordatorios,
])
class BaseDatos extends _$BaseDatos {
  BaseDatos([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'app_academica'));

  /// 1: perfil y escala. 2: semestres y materias. 3: evaluaciones.
  /// 4: bloques de horario. 5: tareas, recordatorios, y hora y modo de
  /// avisos en las evaluaciones.
  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _insertarRecordatoriosPorDefecto();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(semestres);
            await m.createTable(materias);
          }
          if (from < 3) {
            await m.createTable(evaluaciones);
          }
          if (from < 4) {
            await m.createTable(bloquesHorario);
          }
          if (from < 5) {
            // Si venía de antes del 3, createTable(evaluaciones) ya la creó
            // con las columnas nuevas; agregarlas otra vez daría error.
            if (from >= 3) {
              await m.addColumn(evaluaciones, evaluaciones.hora);
              await m.addColumn(evaluaciones, evaluaciones.avisos);
            }
            await m.createTable(tareasEventos);
            await m.createTable(recordatorios);
            await _insertarRecordatoriosPorDefecto();
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  // ---------------------------------------------------------------- Perfil

  static const _idPerfil = 1;

  /// Emite la configuración cada vez que cambia en la base de datos.
  /// Si aún no se ha guardado nada, emite el perfil vacío con la escala ITM.
  Stream<ConfiguracionUsuario> observarConfiguracion() {
    final consulta = select(perfiles)..where((t) => t.id.equals(_idPerfil));
    return consulta.watchSingleOrNull().map((fila) {
      if (fila == null) return configuracionInicial;
      return (
        perfil: Perfil(
          nombre: fila.nombre,
          institucion: fila.institucion,
          programa: fila.programa,
        ),
        escala: ConfiguracionEscala(
          notaMinima: fila.notaMinima,
          notaMaxima: fila.notaMaxima,
          notaAprobatoria: fila.notaAprobatoria,
          decimales: fila.decimales,
          modo: fila.modoRedondeo,
          redondearIntermedias: fila.redondearIntermedias,
        ),
      );
    });
  }

  /// Inserta la fila la primera vez y la actualiza las siguientes.
  Future<void> guardarConfiguracion(
    Perfil perfil,
    ConfiguracionEscala escala,
  ) async {
    await into(perfiles).insertOnConflictUpdate(
      PerfilesCompanion(
        id: const Value(_idPerfil),
        nombre: Value(perfil.nombre.trim()),
        institucion: Value(perfil.institucion.trim()),
        programa: Value(perfil.programa.trim()),
        notaMinima: Value(escala.notaMinima),
        notaMaxima: Value(escala.notaMaxima),
        notaAprobatoria: Value(escala.notaAprobatoria),
        decimales: Value(escala.decimales),
        modoRedondeo: Value(escala.modo),
        redondearIntermedias: Value(escala.redondearIntermedias),
      ),
    );
  }

  // ------------------------------------------------------------- Semestres

  static Semestre _aSemestre(SemestreFila f) => Semestre(
        id: f.id,
        nombre: f.nombre,
        fechaInicio: f.fechaInicio,
        fechaFin: f.fechaFin,
        activo: f.activo,
      );

  /// Del más reciente al más antiguo ("2026-2" antes que "2026-1").
  Stream<List<Semestre>> observarSemestres() {
    final consulta = select(semestres)
      ..orderBy([(t) => OrderingTerm.desc(t.nombre)]);
    return consulta.watch().map((filas) => filas.map(_aSemestre).toList());
  }

  /// Crea o actualiza. Si queda activo, desactiva los demás.
  /// Devuelve el id del semestre.
  Future<int> guardarSemestre(Semestre s) {
    return transaction(() async {
      if (s.activo) {
        await update(semestres)
            .write(const SemestresCompanion(activo: Value(false)));
      }
      final datos = SemestresCompanion(
        nombre: Value(s.nombre.trim()),
        fechaInicio: Value(s.fechaInicio),
        fechaFin: Value(s.fechaFin),
        activo: Value(s.activo),
      );
      final id = s.id;
      if (id == null) return into(semestres).insert(datos);
      await (update(semestres)..where((t) => t.id.equals(id))).write(datos);
      return id;
    });
  }

  Future<void> marcarActivo(int id) {
    return transaction(() async {
      await update(semestres)
          .write(const SemestresCompanion(activo: Value(false)));
      await (update(semestres)..where((t) => t.id.equals(id)))
          .write(const SemestresCompanion(activo: Value(true)));
    });
  }

  /// Borra el semestre y todas sus materias.
  Future<void> eliminarSemestre(int id) {
    return transaction(() async {
      await (delete(materias)..where((t) => t.semestreId.equals(id))).go();
      await (delete(semestres)..where((t) => t.id.equals(id))).go();
    });
  }

  // -------------------------------------------------------------- Materias

  static Materia _aMateria(MateriaFila f) => Materia(
        id: f.id,
        semestreId: f.semestreId,
        nombre: f.nombre,
        docente: f.docente,
        creditos: f.creditos,
        color: f.color,
        estado: f.estado,
        fechaCancelacion: f.fechaCancelacion,
        notaFinal: f.notaFinal,
      );

  Stream<List<Materia>> observarMaterias(int semestreId) {
    final consulta = select(materias)
      ..where((t) => t.semestreId.equals(semestreId))
      ..orderBy([(t) => OrderingTerm.asc(t.nombre)]);
    return consulta.watch().map((filas) => filas.map(_aMateria).toList());
  }

  /// Las materias de todos los semestres (para el promedio acumulado).
  Stream<List<Materia>> observarTodasLasMaterias() {
    return select(materias)
        .watch()
        .map((filas) => filas.map(_aMateria).toList());
  }

  Stream<Materia?> observarMateria(int id) {
    final consulta = select(materias)..where((t) => t.id.equals(id));
    return consulta
        .watchSingleOrNull()
        .map((fila) => fila == null ? null : _aMateria(fila));
  }

  /// Crea o actualiza. Devuelve el id de la materia.
  Future<int> guardarMateria(Materia m) async {
    final datos = MateriasCompanion(
      semestreId: Value(m.semestreId),
      nombre: Value(m.nombre.trim()),
      docente: Value(m.docente.trim()),
      creditos: Value(m.creditos),
      color: Value(m.color),
      estado: Value(m.estado),
      fechaCancelacion: Value(m.fechaCancelacion),
      notaFinal: Value(m.notaFinal),
    );
    final id = m.id;
    if (id == null) return into(materias).insert(datos);
    await (update(materias)..where((t) => t.id.equals(id))).write(datos);
    return id;
  }

  Future<void> eliminarMateria(int id) async {
    await (delete(materias)..where((t) => t.id.equals(id))).go();
  }

  // ---------------------------------------------------------- Evaluaciones

  static Evaluacion _aEvaluacion(EvaluacionFila f) => Evaluacion(
        id: f.id,
        materiaId: f.materiaId,
        padreId: f.padreId,
        nombre: f.nombre,
        porcentaje: f.porcentaje,
        nota: f.nota,
        fecha: f.fecha,
        notaSupuesta: f.notaSupuesta,
        hora: f.hora,
        avisos: f.avisos,
      );

  /// Todas las evaluaciones de una materia (primer nivel y sub-evaluaciones),
  /// en el orden en que se crearon.
  Stream<List<Evaluacion>> observarEvaluaciones(int materiaId) {
    final consulta = select(evaluaciones)
      ..where((t) => t.materiaId.equals(materiaId))
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    return consulta.watch().map((filas) => filas.map(_aEvaluacion).toList());
  }

  /// Todas las evaluaciones de todas las materias (para la Agenda; el
  /// filtro por estado de la materia lo hacen las funciones de agenda).
  Stream<List<Evaluacion>> observarTodasLasEvaluaciones() {
    final consulta = select(evaluaciones)
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    return consulta.watch().map((filas) => filas.map(_aEvaluacion).toList());
  }

  /// Crea o actualiza. No toca el modo de avisos (ver [fijarModoAvisos]).
  /// Sin fecha, la hora se guarda vacía. Devuelve el id de la evaluación.
  Future<int> guardarEvaluacion(Evaluacion e) async {
    final datos = EvaluacionesCompanion(
      materiaId: Value(e.materiaId),
      padreId: Value(e.padreId),
      nombre: Value(e.nombre.trim()),
      porcentaje: Value(e.porcentaje),
      nota: Value(e.nota),
      fecha: Value(e.fecha),
      notaSupuesta: Value(e.notaSupuesta),
      hora: Value(e.fecha == null ? null : e.hora),
    );
    final id = e.id;
    if (id == null) return into(evaluaciones).insert(datos);
    await (update(evaluaciones)..where((t) => t.id.equals(id))).write(datos);
    return id;
  }

  /// Fija (o quita, con null) la nota supuesta de una evaluación. Solo
  /// toca esa columna, para no pisar cambios hechos en otro lado.
  Future<void> guardarNotaSupuesta(int id, int? valor) async {
    await (update(evaluaciones)..where((t) => t.id.equals(id)))
        .write(EvaluacionesCompanion(notaSupuesta: Value(valor)));
  }

  /// Quita todas las notas supuestas de una materia.
  Future<void> quitarNotasSupuestas(int materiaId) async {
    await (update(evaluaciones)..where((t) => t.materiaId.equals(materiaId)))
        .write(const EvaluacionesCompanion(notaSupuesta: Value(null)));
  }

  /// Borra la evaluación y sus sub-evaluaciones.
  Future<void> eliminarEvaluacion(int id) {
    return transaction(() async {
      await (delete(evaluaciones)..where((t) => t.padreId.equals(id))).go();
      await (delete(evaluaciones)..where((t) => t.id.equals(id))).go();
    });
  }

  // --------------------------------------------------------------- Horario

  static BloqueHorario _aBloque(BloqueFila f) => BloqueHorario(
        id: f.id,
        materiaId: f.materiaId,
        dia: f.dia,
        inicio: f.inicio,
        fin: f.fin,
        salon: f.salon,
      );

  /// Los bloques de todas las materias de un semestre (de cualquier estado;
  /// el filtro de canceladas y cerradas lo hacen las funciones de horario).
  /// Es una consulta con JOIN: se vuelve a emitir si cambia un bloque o
  /// una materia.
  Stream<List<BloqueHorario>> observarBloquesDeSemestre(int semestreId) {
    final consulta = select(bloquesHorario).join([
      innerJoin(materias, materias.id.equalsExp(bloquesHorario.materiaId)),
    ])
      ..where(materias.semestreId.equals(semestreId));
    return consulta.watch().map(
          (filas) => [
            for (final f in filas) _aBloque(f.readTable(bloquesHorario)),
          ],
        );
  }

  /// Los bloques de una materia (para su detalle y su formulario).
  Stream<List<BloqueHorario>> observarBloquesDeMateria(int materiaId) {
    final consulta = select(bloquesHorario)
      ..where((t) => t.materiaId.equals(materiaId))
      ..orderBy([
        (t) => OrderingTerm.asc(t.dia),
        (t) => OrderingTerm.asc(t.inicio),
      ]);
    return consulta.watch().map((filas) => filas.map(_aBloque).toList());
  }

  /// Crea o actualiza. Devuelve el id del bloque.
  Future<int> guardarBloque(BloqueHorario b) async {
    final datos = BloquesHorarioCompanion(
      materiaId: Value(b.materiaId),
      dia: Value(b.dia),
      inicio: Value(b.inicio),
      fin: Value(b.fin),
      salon: Value(b.salon.trim()),
    );
    final id = b.id;
    if (id == null) return into(bloquesHorario).insert(datos);
    await (update(bloquesHorario)..where((t) => t.id.equals(id))).write(datos);
    return id;
  }

  Future<void> eliminarBloque(int id) async {
    await (delete(bloquesHorario)..where((t) => t.id.equals(id))).go();
  }

  /// Guarda varias clases a la vez (una por día elegido). Todo o nada.
  Future<void> guardarBloques(List<BloqueHorario> bloques) {
    return transaction(() async {
      for (final b in bloques) {
        await guardarBloque(b);
      }
    });
  }

  /// Guarda la materia y deja su horario exactamente como [clases]:
  /// inserta las nuevas, actualiza las cambiadas y borra las quitadas.
  /// Es una transacción: si algo falla, no queda nada a medias.
  /// Devuelve el id de la materia.
  Future<int> guardarMateriaConHorario(
    Materia materia,
    List<BloqueHorario> clases,
  ) {
    return transaction(() async {
      // Si es nueva, aquí nace su id; las clases lo necesitan.
      final id = await guardarMateria(materia);
      final antes = materia.id == null
          ? const <BloqueHorario>[]
          : await (select(bloquesHorario)
                ..where((t) => t.materiaId.equals(id)))
              .map(_aBloque)
              .get();
      final cambios = cambiosDeHorario(
        antes,
        [for (final c in clases) c.copyWith(materiaId: id)],
      );
      for (final idBloque in cambios.eliminar) {
        await eliminarBloque(idBloque);
      }
      for (final b in [...cambios.actualizar, ...cambios.insertar]) {
        await guardarBloque(b);
      }
      return id;
    });
  }

  // ---------------------------------------------------------------- Tareas

  static TareaEvento _aTarea(TareaFila f) => TareaEvento(
        id: f.id,
        materiaId: f.materiaId,
        titulo: f.titulo,
        descripcion: f.descripcion,
        fecha: f.fecha,
        hora: f.hora,
        tipo: f.tipo,
        estado: f.estado,
        avisos: f.avisos,
      );

  /// Todas las tareas, por fecha y hora. El filtro de materias canceladas
  /// o cerradas (D-014) lo hacen las funciones de agenda.
  Stream<List<TareaEvento>> observarTareas() {
    final consulta = select(tareasEventos)
      ..orderBy([
        (t) => OrderingTerm.asc(t.fecha),
        (t) => OrderingTerm.asc(t.hora),
      ]);
    return consulta.watch().map((filas) => filas.map(_aTarea).toList());
  }

  /// Crea o actualiza. No toca el modo de avisos (ver [fijarModoAvisos]);
  /// una tarea nueva empieza con la configuración global.
  /// Devuelve el id de la tarea.
  Future<int> guardarTarea(TareaEvento t) async {
    final datos = TareasEventosCompanion(
      materiaId: Value(t.materiaId),
      titulo: Value(t.titulo.trim()),
      descripcion: Value(t.descripcion.trim()),
      fecha: Value(soloDia(t.fecha)),
      hora: Value(t.hora),
      tipo: Value(t.tipo),
      estado: Value(t.estado),
    );
    final id = t.id;
    if (id == null) return into(tareasEventos).insert(datos);
    await (update(tareasEventos)..where((f) => f.id.equals(id))).write(datos);
    return id;
  }

  /// Solo cambia el estado (pendiente / hecha).
  Future<void> marcarTarea(int id, EstadoTarea estado) async {
    await (update(tareasEventos)..where((t) => t.id.equals(id)))
        .write(TareasEventosCompanion(estado: Value(estado)));
  }

  /// Borra la tarea; sus recordatorios propios se borran en cascada.
  Future<void> eliminarTarea(int id) async {
    await (delete(tareasEventos)..where((t) => t.id.equals(id))).go();
  }

  // ---------------------------------------------------------- Recordatorios

  static Recordatorio _aRecordatorio(RecordatorioFila f) => Recordatorio(
        id: f.id,
        tareaId: f.tareaId,
        evaluacionId: f.evaluacionId,
        clase: f.clase,
        cantidad: f.cantidad,
        hora: f.hora,
      );

  static RecordatoriosCompanion _datosRecordatorio(Recordatorio r) =>
      RecordatoriosCompanion(
        tareaId: Value(r.tareaId),
        evaluacionId: Value(r.evaluacionId),
        clase: Value(r.clase),
        cantidad: Value(r.cantidad),
        hora: Value(
          r.clase == ClaseRecordatorio.diasAntesALaHora ? r.hora : null,
        ),
      );

  /// Los recordatorios de un dueño: los globales si no se da ningún id.
  static Expression<bool> _deDueno(
    $RecordatoriosTable t, {
    int? tareaId,
    int? evaluacionId,
  }) {
    if (tareaId != null) return t.tareaId.equals(tareaId);
    if (evaluacionId != null) return t.evaluacionId.equals(evaluacionId);
    return t.tareaId.isNull() & t.evaluacionId.isNull();
  }

  SimpleSelectStatement<$RecordatoriosTable, RecordatorioFila> _consulta({
    int? tareaId,
    int? evaluacionId,
  }) {
    return select(recordatorios)
      ..where(
        (t) => _deDueno(t, tareaId: tareaId, evaluacionId: evaluacionId),
      )
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
  }

  Future<void> _insertarRecordatoriosPorDefecto() async {
    await batch((b) {
      b.insertAll(recordatorios, [
        for (final r in recordatoriosPorDefecto) _datosRecordatorio(r),
      ]);
    });
  }

  /// Todos: globales y propios (para planificar los avisos).
  Stream<List<Recordatorio>> observarTodosLosRecordatorios() {
    final consulta = select(recordatorios)
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    return consulta
        .watch()
        .map((filas) => filas.map(_aRecordatorio).toList());
  }

  /// Los de Configuración.
  Stream<List<Recordatorio>> observarRecordatoriosGlobales() => _consulta()
      .watch()
      .map((filas) => filas.map(_aRecordatorio).toList());

  /// Los propios de una tarea.
  Stream<List<Recordatorio>> observarRecordatoriosDeTarea(int tareaId) =>
      _consulta(tareaId: tareaId)
          .watch()
          .map((filas) => filas.map(_aRecordatorio).toList());

  /// Los propios de una evaluación.
  Stream<List<Recordatorio>> observarRecordatoriosDeEvaluacion(
    int evaluacionId,
  ) =>
      _consulta(evaluacionId: evaluacionId)
          .watch()
          .map((filas) => filas.map(_aRecordatorio).toList());

  /// Crea o actualiza. Rechaza uno inválido o uno nuevo que pase del
  /// máximo de su lista. Devuelve el id del recordatorio.
  Future<int> guardarRecordatorio(Recordatorio r) {
    if (!r.esValido) {
      throw ArgumentError.value(r.validar(), 'r', 'Recordatorio inválido');
    }
    if (r.tareaId != null && r.evaluacionId != null) {
      throw ArgumentError('Un recordatorio no puede tener tarea y evaluación.');
    }
    return transaction(() async {
      final datos = _datosRecordatorio(r);
      final id = r.id;
      if (id != null) {
        await (update(recordatorios)..where((t) => t.id.equals(id)))
            .write(datos);
        return id;
      }
      final hermanos =
          await _consulta(tareaId: r.tareaId, evaluacionId: r.evaluacionId)
              .get();
      if (!puedeAgregarRecordatorio(hermanos.length)) {
        throw StateError('Máximo $maxRecordatorios recordatorios.');
      }
      return into(recordatorios).insert(datos);
    });
  }

  Future<void> eliminarRecordatorio(int id) async {
    await (delete(recordatorios)..where((t) => t.id.equals(id))).go();
  }

  /// Lo que guarda la sección "Avisos" de un formulario: fija el modo de la
  /// tarea o evaluación (se da uno de los dos ids) y deja sus recordatorios
  /// propios exactamente como [propios] (en "Global" o "Sin avisos" quedan
  /// sin propios). Todo o nada.
  Future<void> guardarAvisosDe(
    ModoAvisos modo,
    List<Recordatorio> propios, {
    int? tareaId,
    int? evaluacionId,
  }) {
    if ((tareaId == null) == (evaluacionId == null)) {
      throw ArgumentError('Da el id de una tarea o de una evaluación.');
    }
    if (modo == ModoAvisos.propios) {
      if (propios.length > maxRecordatorios) {
        throw StateError('Máximo $maxRecordatorios recordatorios.');
      }
      for (final r in propios) {
        if (!r.esValido) {
          throw ArgumentError.value(r.validar(), 'propios',
              'Recordatorio inválido');
        }
      }
    }
    return transaction(() async {
      if (tareaId != null) {
        await (update(tareasEventos)..where((t) => t.id.equals(tareaId)))
            .write(TareasEventosCompanion(avisos: Value(modo)));
      } else {
        await (update(evaluaciones)..where((t) => t.id.equals(evaluacionId!)))
            .write(EvaluacionesCompanion(avisos: Value(modo)));
      }
      await (delete(recordatorios)
            ..where((t) =>
                _deDueno(t, tareaId: tareaId, evaluacionId: evaluacionId)))
          .go();
      if (modo != ModoAvisos.propios) return;
      // En el orden de la lista: el orden de los ids es el de los avisos.
      for (final r in propios) {
        final copia =
            r.copiaPara(tareaId: tareaId, evaluacionId: evaluacionId);
        await into(recordatorios).insert(_datosRecordatorio(copia));
      }
    });
  }

  /// Cambia el modo de avisos de una tarea o de una evaluación (se da uno
  /// de los dos ids). Al pasar a "Propios" sin tener ninguno, copia los
  /// globales; al salir de "Propios", borra los suyos. Todo o nada.
  Future<void> fijarModoAvisos(
    ModoAvisos modo, {
    int? tareaId,
    int? evaluacionId,
  }) {
    if ((tareaId == null) == (evaluacionId == null)) {
      throw ArgumentError('Da el id de una tarea o de una evaluación.');
    }
    return transaction(() async {
      if (tareaId != null) {
        await (update(tareasEventos)..where((t) => t.id.equals(tareaId)))
            .write(TareasEventosCompanion(avisos: Value(modo)));
      } else {
        await (update(evaluaciones)..where((t) => t.id.equals(evaluacionId!)))
            .write(EvaluacionesCompanion(avisos: Value(modo)));
      }

      if (modo != ModoAvisos.propios) {
        await (delete(recordatorios)
              ..where((t) => _deDueno(t,
                  tareaId: tareaId, evaluacionId: evaluacionId)))
            .go();
        return;
      }
      final propios =
          await _consulta(tareaId: tareaId, evaluacionId: evaluacionId).get();
      if (propios.isNotEmpty) return;
      final globales = await _consulta().get();
      for (final g in globales) {
        final copia = _aRecordatorio(g)
            .copiaPara(tareaId: tareaId, evaluacionId: evaluacionId);
        await into(recordatorios).insert(_datosRecordatorio(copia));
      }
    });
  }
}
