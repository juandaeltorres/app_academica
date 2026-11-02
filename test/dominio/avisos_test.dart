import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/agenda.dart';
import 'package:app_academica/dominio/avisos.dart';
import 'package:app_academica/dominio/evaluacion.dart';
import 'package:app_academica/dominio/materia.dart';
import 'package:app_academica/dominio/recordatorio.dart';
import 'package:app_academica/dominio/tarea_evento.dart';

const calculo = Materia(
    id: 1, semestreId: 1, nombre: 'Cálculo', creditos: 3, color: 0xFF6A4BC4);
const ingles = Materia(
    id: 3,
    semestreId: 1,
    nombre: 'Inglés',
    creditos: 2,
    color: 0xFF00838F,
    estado: EstadoMateria.cancelada);
const materias = [calculo, ingles];

/// Lunes 2 de noviembre de 2026, 10:30.
final ahora = DateTime(2026, 11, 2, 10, 30);

/// Los globales por defecto: 1 día antes a las 19:00 y 1 hora antes.
const globales = recordatoriosPorDefecto;

TareaEvento tarea(
  int id,
  int dia, {
  int? hora,
  int? materiaId,
  bool hecha = false,
  ModoAvisos avisos = ModoAvisos.global,
}) =>
    TareaEvento(
      id: id,
      titulo: 'Tarea $id',
      fecha: DateTime(2026, 11, dia),
      hora: hora,
      materiaId: materiaId,
      estado: hecha ? EstadoTarea.hecha : EstadoTarea.pendiente,
      avisos: avisos,
    );

List<Aviso> plan(
  List<TareaEvento> tareas, {
  List<Evaluacion> evaluaciones = const [],
  List<Recordatorio> recordatorios = globales,
}) =>
    planificarAvisos(
      itemsAgenda(tareas, materias, evaluaciones: evaluaciones),
      recordatorios,
      ahora,
    );

void main() {
  group('momentoDelAviso', () {
    final jueves = DateTime(2026, 11, 5);

    test('N minutos antes de la hora', () {
      expect(momentoDelAviso(const Recordatorio.antes(60), jueves, 14 * 60),
          DateTime(2026, 11, 5, 13, 0));
      expect(momentoDelAviso(const Recordatorio.antes(30), jueves, 8 * 60),
          DateTime(2026, 11, 5, 7, 30));
      expect(momentoDelAviso(const Recordatorio.antes(0), jueves, 600),
          DateTime(2026, 11, 5, 10, 0));
    });

    test('antes de la hora puede caer el día anterior', () {
      expect(momentoDelAviso(const Recordatorio.antes(120), jueves, 60),
          DateTime(2026, 11, 4, 23, 0));
      expect(momentoDelAviso(const Recordatorio.antes(2880), jueves, 600),
          DateTime(2026, 11, 3, 10, 0));
    });

    test('sin hora del evento, "antes de la hora" no aplica', () {
      expect(momentoDelAviso(const Recordatorio.antes(60), jueves, null),
          isNull);
    });

    test('N días antes a una hora, con o sin hora del evento', () {
      const r = Recordatorio.diasAntes(1, 19 * 60);
      expect(momentoDelAviso(r, jueves, null), DateTime(2026, 11, 4, 19, 0));
      expect(momentoDelAviso(r, jueves, 600), DateTime(2026, 11, 4, 19, 0));
      expect(momentoDelAviso(const Recordatorio.diasAntes(0, 360), jueves, null),
          DateTime(2026, 11, 5, 6, 0));
    });

    test('días antes cruza el mes', () {
      expect(
        momentoDelAviso(
            const Recordatorio.diasAntes(3, 1080), DateTime(2026, 12, 1), null),
        DateTime(2026, 11, 28, 18, 0),
      );
    });
  });

  group('planificarAvisos', () {
    test('tarea con hora: sale el del día antes y el de una hora antes', () {
      final p = plan([tarea(7, 5, hora: 14 * 60, materiaId: 1)]);
      expect([for (final a in p) a.momento], [
        DateTime(2026, 11, 4, 19, 0),
        DateTime(2026, 11, 5, 13, 0),
      ]);
      expect([for (final a in p) a.id],
          [idAvisoTarea(7, 0), idAvisoTarea(7, 1)]);
    });

    test('sin hora solo sale el del día antes', () {
      final p = plan([tarea(7, 5)]);
      expect(p.single.momento, DateTime(2026, 11, 4, 19, 0));
    });

    test('una tarea hecha no genera avisos', () {
      expect(plan([tarea(7, 5, hora: 600, hecha: true)]), isEmpty);
    });

    test('un momento ya pasado no sale', () {
      // Hoy a las 11:00: el "día antes" (ayer 19:00) ya pasó; el de una
      // hora antes (10:00) también.
      expect(plan([tarea(7, 2, hora: 11 * 60)]), isEmpty);
      // Hoy a las 12:00: sale el de las 11:00.
      expect(plan([tarea(8, 2, hora: 12 * 60)]).single.momento,
          DateTime(2026, 11, 2, 11, 0));
    });

    test('justo ahora tampoco sale', () {
      final p = plan([tarea(7, 2, hora: 11 * 60 + 30)]);
      expect(p, isEmpty);
    });

    test('una fecha pasada no genera avisos', () {
      expect(plan([tarea(7, 1, hora: 600)]), isEmpty);
    });

    test('materia cancelada: sus avisos no salen (D-014)', () {
      expect(plan([tarea(7, 5, hora: 600, materiaId: 3)]), isEmpty);
    });

    test('modo sin avisos', () {
      expect(plan([tarea(7, 5, hora: 600, avisos: ModoAvisos.ninguno)]),
          isEmpty);
    });

    test('modo propios: solo los suyos, no los globales', () {
      final p = plan(
        [tarea(7, 5, hora: 600, avisos: ModoAvisos.propios)],
        recordatorios: [
          ...globales,
          const Recordatorio.diasAntes(2, 18 * 60, tareaId: 7),
        ],
      );
      expect(p.single.momento, DateTime(2026, 11, 3, 18, 0));
    });

    test('los propios de otra tarea no afectan', () {
      final p = plan(
        [tarea(7, 5)],
        recordatorios: [
          ...globales,
          const Recordatorio.diasAntes(2, 18 * 60, tareaId: 99),
        ],
      );
      expect(p.single.momento, DateTime(2026, 11, 4, 19, 0));
    });

    test('dos recordatorios en el mismo minuto: sale uno', () {
      final p = plan(
        [tarea(7, 5, hora: 20 * 60)],
        recordatorios: const [
          Recordatorio.diasAntes(1, 20 * 60),
          Recordatorio.antes(1440),
        ],
      );
      expect(p.length, 1);
    });

    test('sin recordatorios globales no hay avisos', () {
      expect(plan([tarea(7, 5, hora: 600)], recordatorios: const []), isEmpty);
    });

    test('evaluación con fecha: avisa; con nota registrada, no', () {
      final parcial = Evaluacion(
        id: 4,
        materiaId: 1,
        nombre: 'Parcial 2',
        porcentaje: 3000,
        fecha: DateTime(2026, 11, 6),
        hora: 8 * 60,
      );
      final p = plan(const [], evaluaciones: [parcial]);
      expect([for (final a in p) a.id],
          [idAvisoEvaluacion(4, 0), idAvisoEvaluacion(4, 1)]);
      expect(p.first.titulo, 'Evaluación: Parcial 2');
      expect(plan(const [], evaluaciones: [parcial.conNota(400)]), isEmpty);
    });

    test('ordena por momento y respeta el máximo', () {
      final tareas = [for (var i = 1; i <= 20; i++) tarea(i, 3 + i % 10)];
      final todos = planificarAvisos(
          itemsAgenda(tareas, materias), globales, ahora);
      expect(todos.length, 20);
      for (var i = 1; i < todos.length; i++) {
        expect(!todos[i].momento.isBefore(todos[i - 1].momento), isTrue);
      }
      final pocos = planificarAvisos(
          itemsAgenda(tareas, materias), globales, ahora, max: 5);
      expect(pocos, todos.take(5).toList());
    });

    test('los ids de tareas y evaluaciones no chocan y caben en 32 bits', () {
      expect(idAvisoTarea(5, 0), isNot(idAvisoEvaluacion(5, 0)));
      expect(idAvisoEvaluacion(99999999, 4), lessThan(2147483647));
    });
  });

  group('textos', () {
    test('cuandoEs desde el día del aviso', () {
      final jueves = DateTime(2026, 11, 5);
      expect(cuandoEs(jueves, 14 * 60, DateTime(2026, 11, 4, 19)),
          'Mañana a las 14:00');
      expect(cuandoEs(jueves, 14 * 60, DateTime(2026, 11, 5, 13)),
          'Hoy a las 14:00');
      expect(cuandoEs(jueves, null, DateTime(2026, 11, 2, 19)),
          'Jueves 5 de noviembre');
    });

    test('título y cuerpo de una tarea', () {
      final p = plan([tarea(7, 5, hora: 14 * 60, materiaId: 1)]);
      expect(p.first.titulo, 'Tarea: Tarea 7');
      expect(p.first.cuerpo, 'Cálculo · Mañana a las 14:00');
      expect(p.last.cuerpo, 'Cálculo · Hoy a las 14:00');
    });
  });

  test('descomponerMinutos', () {
    expect(descomponerMinutos(0), (0, UnidadAntes.minutos));
    expect(descomponerMinutos(30), (30, UnidadAntes.minutos));
    expect(descomponerMinutos(90), (90, UnidadAntes.minutos));
    expect(descomponerMinutos(120), (2, UnidadAntes.horas));
    expect(descomponerMinutos(1440), (1, UnidadAntes.dias));
    expect(descomponerMinutos(2880), (2, UnidadAntes.dias));
  });

  group('formulario de avisos (5b)', () {
    test('propiosIniciales: copia los globales si no hay guardados', () {
      final p = propiosIniciales(const [], globales);
      expect(p.length, globales.length);
      expect(p.every((r) => r.id == null && r.esGlobal), isTrue);
      expect([for (final r in p) r.descripcion],
          [for (final r in globales) r.descripcion]);
    });

    test('propiosIniciales: usa los guardados si los hay', () {
      const guardados = [
        Recordatorio(
            id: 9,
            tareaId: 7,
            clase: ClaseRecordatorio.diasAntesALaHora,
            cantidad: 3,
            hora: 1080),
      ];
      expect(propiosIniciales(guardados, globales), guardados);
    });

    test('propiosIniciales con globales vacíos da lista vacía', () {
      expect(propiosIniciales(const [], const []), isEmpty);
    });

    test('avisosQueNoSaldran: "antes de la hora" sin hora del evento', () {
      expect(avisosQueNoSaldran(globales, null),
          [const Recordatorio.antes(60)]);
      expect(avisosQueNoSaldran(globales, 600), isEmpty);
      expect(
          avisosQueNoSaldran(
              const [Recordatorio.diasAntes(1, 1140)], null),
          isEmpty);
    });
  });
}
