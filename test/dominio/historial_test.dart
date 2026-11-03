import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/bloque_horario.dart';
import 'package:app_academica/dominio/configuracion_escala.dart';
import 'package:app_academica/dominio/evaluacion.dart';
import 'package:app_academica/dominio/historial.dart';
import 'package:app_academica/dominio/horario.dart';
import 'package:app_academica/dominio/materia.dart';
import 'package:app_academica/dominio/pensum.dart';
import 'package:app_academica/dominio/semestre.dart';

const escala = ConfiguracionEscala.itm;

MateriaPensum conId(MateriaPensum m, {String? codigo, String? nombre}) =>
    MateriaPensum(
      id: m.orden + 1,
      pensumId: 1,
      clave: m.clave,
      codigo: codigo ?? m.codigo,
      nombre: nombre ?? m.nombre,
      nivel: m.nivel,
      creditos: m.creditos,
      area: m.area,
      tipo: m.tipo,
      ciclo: m.ciclo,
      horasPresenciales: m.horasPresenciales,
      horasIndependientes: m.horasIndependientes,
      orden: m.orden,
    );

/// Lo que hay en la app: el pensum del ITM guardado, el semestre
/// "2026 - 2" y las dos materias que el usuario creó a mano.
class Estado {
  Estado({
    required this.pensum,
    required this.semestres,
    required this.materias,
    required this.evaluaciones,
    required this.bloques,
  });

  List<MateriaPensum> pensum;
  List<Semestre> semestres;
  List<Materia> materias;
  List<Evaluacion> evaluaciones;
  List<BloqueHorario> bloques;

  PlanCarga plan(CargaHistorial carga) => planCarga(
        carga,
        materiasPensum: pensum,
        semestres: semestres,
        materias: materias,
        evaluaciones: evaluaciones,
        escala: escala,
        bloques: bloques,
      );

  /// Hace en memoria lo mismo que `aplicarCarga` en la base.
  void aplicar(PlanCarga plan) {
    final cambiosPensum = {for (final c in plan.pensum) c.materia.id: c};
    pensum = [
      for (final m in pensum)
        if (cambiosPensum[m.id] case final c?)
          conId(m, codigo: c.codigo, nombre: c.nombre)
        else
          m,
    ];
    final renombrar = plan.renombrarSemestre;
    if (renombrar != null) {
      semestres = [
        for (final s in semestres)
          s.id == renombrar.$1.id
              ? Semestre(
                  id: s.id,
                  nombre: renombrar.$2,
                  activo: s.activo,
                  fechaInicio: s.fechaInicio,
                  fechaFin: s.fechaFin,
                )
              : s,
      ];
    }
    void horario(int materiaId, List<BloqueHorario> clases) {
      bloques = [
        for (final b in bloques)
          if (b.materiaId != materiaId) b,
        for (final b in clases) b.copyWith(materiaId: materiaId),
      ];
    }

    var siguiente = 100;
    int idDe(String nombre) {
      for (final s in semestres) {
        if (s.nombre == nombre) return s.id!;
      }
      final id = siguiente++;
      semestres = [...semestres, Semestre(id: id, nombre: nombre)];
      return id;
    }

    void notas(int materiaId, List<NotaCargada> lista) {
      for (var i = 0; i < lista.length; i++) {
        evaluaciones = [
          ...evaluaciones,
          Evaluacion(
            id: 1000 + evaluaciones.length,
            materiaId: materiaId,
            nombre: 'Nota ${i + 1}',
            porcentaje: lista[i].porcentaje,
            nota: lista[i].nota,
          ),
        ];
      }
    }

    var idMateria = 500;
    for (final h in plan.historicas) {
      materias = [
        ...materias,
        Materia(
          id: idMateria++,
          semestreId: idDe(h.periodo),
          nombre: h.nombre,
          creditos: h.creditos,
          color: 0,
          estado: h.aprobada ? EstadoMateria.aprobada : EstadoMateria.reprobada,
          notaFinal: h.nota,
          materiaPensumId: h.pensum.id,
        ),
      ];
    }
    final porId = {for (final c in plan.cambios) c.materia.id: c};
    materias = [
      for (final m in materias)
        if (porId[m.id] case final c?)
          Materia(
            id: m.id,
            semestreId: m.semestreId,
            nombre: c.nombre ?? m.nombre,
            docente: c.docente ?? m.docente,
            creditos: c.creditos ?? m.creditos,
            color: m.color,
            materiaPensumId: c.pensum.id,
          )
        else
          m,
    ];
    for (final c in plan.cambios) {
      notas(c.materia.id!, c.notas);
      if (c.horario case final h?) horario(c.materia.id!, h);
    }
    final fechas = plan.fechasActual;
    if (fechas != null) {
      final id = idDe(plan.semestreActual!);
      semestres = [
        for (final s in semestres)
          s.id == id
              ? Semestre(
                  id: s.id,
                  nombre: s.nombre,
                  activo: s.activo,
                  fechaInicio: fechas.inicio,
                  fechaFin: fechas.fin,
                )
              : s,
      ];
    }
    for (final n in plan.nuevas) {
      final id = idMateria++;
      materias = [
        ...materias,
        Materia(
          id: id,
          semestreId: idDe(plan.semestreActual!),
          nombre: n.nombre,
          docente: n.docente,
          creditos: n.creditos,
          color: 0,
          materiaPensumId: n.pensum.id,
        ),
      ];
      notas(id, n.notas);
      horario(id, n.horario);
    }
  }
}

Estado estadoInicial() => Estado(
      pensum: [
        for (final m in leerPensumJson(
          File('assets/pensums/pensum-itm-ingenieria-sistemas.json')
              .readAsStringSync(),
        ).materias)
          conId(m),
      ],
      semestres: [
        Semestre(
          id: 1,
          nombre: '2026 - 2',
          activo: true,
          fechaInicio: DateTime(2026, 7, 1),
          fechaFin: DateTime(2026, 11, 28),
        ),
      ],
      materias: const [
        Materia(
            id: 4,
            semestreId: 1,
            nombre: 'Física mecánica',
            docente: 'Matro',
            creditos: 4,
            color: 0),
        Materia(
            id: 5,
            semestreId: 1,
            nombre: 'Estructuras de datos.',
            docente: 'Dennis Garro',
            creditos: 5,
            color: 0),
      ],
      bloques: const [
        BloqueHorario(id: 1, materiaId: 5, dia: 1, inicio: 420, fin: 540),
        BloqueHorario(id: 2, materiaId: 5, dia: 3, inicio: 420, fin: 540),
        BloqueHorario(id: 3, materiaId: 5, dia: 4, inicio: 420, fin: 540),
        BloqueHorario(id: 4, materiaId: 4, dia: 7, inicio: 420, fin: 540),
      ],
      evaluaciones: const [
        Evaluacion(
            id: 6, materiaId: 5, nombre: 'Parcial', porcentaje: 2000, nota: 230),
        Evaluacion(id: 7, materiaId: 5, nombre: 'Parcial 2', porcentaje: 2000),
        Evaluacion(
            id: 8, materiaId: 5, nombre: 'Seguimiento', porcentaje: 6000),
      ],
    );

CargaHistorial cargaReal() => leerCargaHistorial(
    File('assets/historial/historial-previo.json').readAsStringSync());

void main() {
  group('normalizarNombre y sugerirMateriaPensum', () {
    test('normaliza tildes, mayúsculas y signos', () {
      expect(normalizarNombre('  ÁLGEBRA   Lineal. '), 'algebra lineal');
      expect(normalizarNombre('Ciencia, Tecnología y Sociedad - CTS'),
          'ciencia tecnologia y sociedad cts');
    });

    test('sugiere por palabras clave', () {
      final pensum = estadoInicial().pensum;
      expect(sugerirMateriaPensum('Estructuras de datos.', pensum)?.clave,
          'estructura-datos');
      expect(sugerirMateriaPensum('Física mecánica', pensum)?.clave,
          'fisica-mecanica');
      expect(sugerirMateriaPensum('CÁLCULO INTEGRAL', pensum)?.clave,
          'calculo-integral');
      expect(
          sugerirMateriaPensum('Fundamentos y diseño de BD', pensum), isNull);
    });

    test('no sugiere si hay dos posibles', () {
      final pensum = estadoInicial().pensum;
      expect(sugerirMateriaPensum('Electiva', pensum), isNull);
      expect(sugerirMateriaPensum('Física', pensum), isNull);
      expect(sugerirMateriaPensum('Electiva II', pensum)?.clave, 'electiva-2');
    });
  });

  group('leerCargaHistorial', () {
    test('lee el archivo incluido en la app', () {
      final c = cargaReal();
      expect(c.codigos.length, 15);
      expect(c.nombresPensum, {
        'estructura-datos': 'Estructura de Datos y Laboratorio',
      });
      expect(c.periodos.map((p) => p.nombre), ['2025-2', '2026-1']);
      expect(c.periodos.expand((p) => p.materias).length, 10);
      expect(c.periodos.first.materias.first.nota, 350);
      expect(c.semestreActual, '2026-2');
      expect(c.nombresAnteriores, ['2026 - 2']);
      expect(c.actuales.length, 5);
      final fisica = c.actuales.firstWhere((m) => m.clave == 'fisica-mecanica');
      expect(fisica.evaluaciones.map((n) => n.porcentaje), [1500, 1500, 1500]);
      expect(fisica.evaluaciones.map((n) => n.nota), [480, 360, 400]);
    });

    List<String> errores(Map<String, dynamic> datos) {
      try {
        leerCargaHistorial(jsonEncode(datos));
        return const [];
      } on HistorialInvalido catch (e) {
        return e.errores;
      }
    }

    test('formato no soportado', () {
      expect(errores({'formatoVersion': 2}).single,
          contains('formato 2 no está soportado'));
    });

    test('materia sin nota final, repetida y porcentajes de más', () {
      final e = errores({
        'formatoVersion': 1,
        'periodos': [
          {
            'nombre': '2025-2',
            'materias': [
              {'clave': 'a', 'nombre': 'A'},
              {'clave': 'b', 'nombre': 'B', 'nota': 4},
              {'clave': 'b', 'nombre': 'B', 'nota': 4},
            ],
          },
        ],
        'semestreActual': {
          'nombre': '2026-2',
          'materias': [
            {
              'clave': 'c',
              'nombre': 'C',
              'evaluaciones': [
                {'porcentaje': 60, 'nota': 3},
                {'porcentaje': 50, 'nota': 3},
              ],
            },
          ],
        },
      });
      expect(e, contains('Periodo 2025-2, materia 1 (a): falta la nota final.'));
      expect(e, contains('Periodo 2025-2: la materia "b" está repetida.'));
      expect(e, contains('Semestre 2026-2, materia 1 (c): los porcentajes '
          'pasan del 100 %.'));
    });
  });

  group('planCarga con los datos reales', () {
    late Estado estado;
    late PlanCarga plan;
    setUp(() {
      estado = estadoInicial();
      plan = estado.plan(cargaReal());
    });

    test('se puede aplicar y no hay diferencias con el pensum', () {
      expect(plan.errores, isEmpty);
      expect(plan.diferencias, isEmpty);
      expect(plan.sePuedeAplicar, isTrue);
    });

    test('pensum: 15 códigos y el nombre de Estructura de Datos', () {
      expect(plan.pensum.length, 15);
      expect(plan.pensum.where((c) => c.codigo != null).length, 15);
      final ed = plan.pensum.singleWhere((c) => c.nombre != null);
      expect(ed.materia.clave, 'estructura-datos');
      expect(ed.nombre, 'Estructura de Datos y Laboratorio');
      expect(ed.codigo, '580506004');
    });

    test('semestres: renombra "2026 - 2" y crea 2025-2 y 2026-1', () {
      expect(plan.renombrarSemestre!.$1.id, 1);
      expect(plan.renombrarSemestre!.$2, '2026-2');
      expect(plan.semestresNuevos, ['2025-2', '2026-1']);
    });

    test('10 materias aprobadas que suman 29 créditos', () {
      expect(plan.historicas.length, 10);
      expect(plan.historicas.every((h) => h.aprobada), isTrue);
      expect(plan.historicas.fold(0, (s, h) => s + h.creditos), 29);
      final logica =
          plan.historicas.singleWhere((h) => h.pensum.clave == 'logica-programacion');
      expect(logica.periodo, '2026-1');
      expect(logica.nombre, 'Lógica de Programación y Laboratorio');
      expect(logica.creditos, 5);
      expect(logica.nota, 500);
    });

    test('Física: se vincula, pasa a 5 créditos y recibe sus 3 notas', () {
      final f = plan.cambios.singleWhere((c) => c.materia.id == 4);
      expect(f.pensum.clave, 'fisica-mecanica');
      expect(f.vincular, isTrue);
      expect(f.creditos, 5);
      expect(f.nombre, isNull);
      expect(f.notas.map((n) => n.nota), [480, 360, 400]);
    });

    test('Estructura: se vincula y se renombra, sin tocar sus evaluaciones',
        () {
      final e = plan.cambios.singleWhere((c) => c.materia.id == 5);
      expect(e.vincular, isTrue);
      expect(e.creditos, isNull);
      expect(e.nombre, 'Estructura de Datos y Laboratorio');
      expect(e.notas, isEmpty);
    });

    test('crea las 3 materias que faltan con sus notas', () {
      expect(plan.nuevas.map((n) => n.pensum.clave), [
        'calculo-integral',
        'fundamentacion-ambiental',
        'fundamentos-bd',
      ]);
      expect(plan.nuevas.map((n) => n.creditos), [3, 2, 2]);
      expect(plan.nuevas.first.nombre, 'Cálculo Integral');
      expect(plan.nuevas.first.notas.map((n) => n.nota), [0, 330, 450]);
    });

    test('promedio acumulado: sin materias cerradas → 4.1 (ITM: 4.10)', () {
      final p = promediosDeCarga(plan, estado.materias, escala);
      expect(p.antes, isNull);
      expect(p.despues, 410);
    });

    test('aplicado una vez, el plan queda vacío (no duplica)', () {
      estado.aplicar(plan);
      final otra = estado.plan(cargaReal());
      expect(otra.errores, isEmpty);
      expect(otra.vacio, isTrue);
      expect(otra.sePuedeAplicar, isFalse);
      expect(estado.materias.length, 2 + 10 + 3);
      expect(estado.evaluaciones.length, 3 + 3 + 9);
      expect(estado.semestres.map((s) => s.nombre),
          ['2026-2', '2025-2', '2026-1']);
      expect(estado.bloques.length, 9);
    });

    test('fechas del semestre 2026-2: 3 ago – 29 nov', () {
      expect(plan.fechasActual!.inicio, DateTime(2026, 8, 3));
      expect(plan.fechasActual!.fin, DateTime(2026, 11, 29));
    });

    test('docentes con el nombre completo del ITM', () {
      final f = plan.cambios.singleWhere((c) => c.materia.id == 4);
      final e = plan.cambios.singleWhere((c) => c.materia.id == 5);
      expect(f.docente, 'Mateo Londoño Osorio');
      expect(e.docente, 'Dennis Alex Garro Agudelo');
      expect(plan.nuevas.first.docente, 'Gerardo Arlen Zapata García');
    });

    test('horario: reemplaza las clases de Física y Estructura', () {
      final f = plan.cambios.singleWhere((c) => c.materia.id == 4);
      expect(f.horarioAntes.length, 1);
      expect(
          f.horario!.map((b) => '${b.dia} ${b.rango} ${b.salon}'),
          [
            '1 18:00 – 20:00 M-107 · Fraternidad',
            '2 18:00 – 20:00 M-205 · Fraternidad',
            '4 18:00 – 20:00 M-205 · Fraternidad',
          ]);
      final e = plan.cambios.singleWhere((c) => c.materia.id == 5);
      expect(e.horarioAntes.length, 3);
      expect(e.horario!.map((b) => b.dia), [2, 3, 4]);
      expect(e.horario!.every((b) => b.inicio == 1200 && b.fin == 1320),
          isTrue);
    });

    test('horario de las materias nuevas, también sábado y domingo', () {
      expect(plan.nuevas.map((n) => n.horario.single.dia), [5, 7, 6]);
      expect(plan.nuevas[1].horario.single.rango, '8:00 – 10:00');
    });

    test('el horario del ITM no tiene choques (martes y jueves se tocan a '
        'las 20:00)', () {
      expect(choques(horarioTrasCarga(plan, estado.bloques)), isEmpty);
      expect(horarioTrasCarga(plan, estado.bloques).length, 9);
    });
  });

  group('días, horas y fechas en texto', () {
    test('diaDesdeTexto', () {
      expect(diaDesdeTexto('lunes'), 1);
      expect(diaDesdeTexto('Miércoles'), 3);
      expect(diaDesdeTexto('sabado'), 6);
      expect(diaDesdeTexto(7), 7);
      expect(diaDesdeTexto('feriado'), isNull);
      expect(diaDesdeTexto(8), isNull);
    });

    test('minutosDesdeTexto', () {
      expect(minutosDesdeTexto('18:00'), 1080);
      expect(minutosDesdeTexto('8:05'), 485);
      expect(minutosDesdeTexto('24:00'), 1440);
      expect(minutosDesdeTexto('24:01'), isNull);
      expect(minutosDesdeTexto('8:5'), isNull);
      expect(minutosDesdeTexto('8:60'), isNull);
    });

    test('fechaDesdeTexto', () {
      expect(fechaDesdeTexto('2026-08-03'), DateTime(2026, 8, 3));
      expect(fechaDesdeTexto('2026-02-30'), isNull);
      expect(fechaDesdeTexto('3/8/2026'), isNull);
    });

    test('una clase con fin antes del inicio no se lee', () {
      expect(
        () => leerCargaHistorial(jsonEncode({
          'formatoVersion': 1,
          'semestreActual': {
            'nombre': '2026-2',
            'materias': [
              {
                'clave': 'x',
                'nombre': 'X',
                'horario': [
                  {'dia': 'lunes', 'inicio': '10:00', 'fin': '8:00'},
                ],
              },
            ],
          },
        })),
        throwsA(isA<HistorialInvalido>().having(
            (e) => e.errores.single, 'error', contains('cada clase'))),
      );
    });
  });

  group('planCarga, casos borde', () {
    test('una clave que no está en el pensum impide aplicar', () {
      final carga = CargaHistorial(periodos: [
        PeriodoCargado('2025-2', const [
          MateriaCargada(clave: 'no-existe', nombre: 'X', nota: 400),
        ]),
      ]);
      final plan = estadoInicial().plan(carga);
      expect(plan.errores, ['2025-2: "no-existe" no está en el pensum.']);
      expect(plan.sePuedeAplicar, isFalse);
    });

    test('nota reprobada, fuera de escala y diferencias con el pensum', () {
      final carga = CargaHistorial(periodos: [
        PeriodoCargado('2025-2', const [
          MateriaCargada(
              clave: 'matematicas-basicas', nombre: 'Mate Básica', nota: 250),
          MateriaCargada(
              clave: 'cts', nombre: 'CTS', nota: 520, creditos: 3),
        ]),
      ]);
      final plan = estadoInicial().plan(carga);
      expect(plan.historicas.first.aprobada, isFalse);
      expect(plan.errores.single, contains('La nota debe estar entre'));
      expect(plan.diferencias.length, 3);
      expect(plan.diferencias.last,
          '2025-2 · Ciencia, Tecnología y Sociedad - CTS: 3 créditos en la '
          'universidad y 2 en el pensum.');
    });

    test('si la materia ya está en ese periodo, no se crea otra vez', () {
      final estado = estadoInicial()
        ..semestres = const [Semestre(id: 2, nombre: '2025-2')]
        ..materias = const [
          Materia(
              id: 9,
              semestreId: 2,
              nombre: 'Matemáticas básicas',
              creditos: 3,
              color: 0),
        ];
      final plan = estado.plan(CargaHistorial(periodos: [
        PeriodoCargado('2025-2', const [
          MateriaCargada(
              clave: 'matematicas-basicas',
              nombre: 'MATEMÁTICAS BÁSICAS',
              nota: 360),
        ]),
      ]));
      expect(plan.vacio, isTrue);
    });
  });

  group('validarMateriaCursada', () {
    final pensum = estadoInicial().pensum;
    MateriaPensum clave(String c) => pensum.firstWhere((m) => m.clave == c);
    final semestres = [
      const Semestre(id: 1, nombre: '2026-2', activo: true),
      const Semestre(id: 2, nombre: '2025-2'),
    ];
    final materias = [
      Materia(
        id: 10,
        semestreId: 2,
        nombre: 'Matemáticas Básicas',
        creditos: 3,
        color: 0,
        estado: EstadoMateria.aprobada,
        notaFinal: 360,
        materiaPensumId: clave('matematicas-basicas').id,
      ),
    ];

    ValidacionCursada validar({
      String periodo = '2025-1',
      MateriaPensum? mp,
      String nombre = '',
      int? creditos,
      int? nota = 400,
    }) =>
        validarMateriaCursada(
          periodo: periodo,
          pensum: mp,
          nombre: nombre,
          creditos: creditos,
          nota: nota,
          materias: materias,
          semestres: semestres,
          escala: escala,
        );

    test('del pensum, sin errores ni avisos', () {
      final v = validar(mp: clave('cts'));
      expect(v.errores, isEmpty);
      expect(v.avisos, isEmpty);
    });

    test('fuera del pensum necesita nombre y créditos', () {
      expect(validar().errores, [
        'Escribe el nombre de la materia.',
        'Los créditos deben estar entre 1 y 30.',
      ]);
      expect(validar(nombre: 'Curso libre', creditos: 2).errores, isEmpty);
      expect(validar(nombre: 'X', creditos: 0).errores.single,
          contains('créditos'));
    });

    test('periodo vacío y nota faltante o fuera de escala', () {
      final v = validar(periodo: '  ', mp: clave('cts'), nota: null);
      expect(v.errores,
          ['Escribe el periodo, ej. 2025-1.', 'Escribe la nota final.']);
      expect(validar(mp: clave('cts'), nota: 510).errores.single,
          contains('La nota debe estar entre'));
      expect(validar(mp: clave('cts'), nota: 355).errores.single,
          contains('decimal'));
    });

    test('avisa si ya está aprobada en otro periodo (no bloquea)', () {
      final v = validar(mp: clave('matematicas-basicas'));
      expect(v.errores, isEmpty);
      expect(v.avisos.single,
          'Matemáticas Básicas ya está aprobada en 2025-2: sus créditos '
          'cuentan una sola vez en el avance.');
    });

    test('avisa si ya está en ese mismo periodo', () {
      final v = validar(periodo: '2025-2', mp: clave('matematicas-basicas'));
      expect(v.avisos.single,
          'Matemáticas Básicas ya está registrada en 2025-2.');
    });

    test('avisa si el periodo es el semestre activo', () {
      expect(validar(periodo: '2026-2', mp: clave('cts')).avisos.single,
          contains('es el semestre activo'));
    });

    test('materiaCursada: aprobada o reprobada según la escala', () {
      final a = materiaCursada(pensum: clave('cts'), nota: 300, escala: escala);
      expect(a.estado, EstadoMateria.aprobada);
      expect(a.nombre, 'Ciencia, Tecnología y Sociedad - CTS');
      expect(a.creditos, 2);
      expect(a.materiaPensumId, clave('cts').id);
      final r = materiaCursada(
          nombre: ' Curso libre ', creditos: 2, nota: 290, escala: escala);
      expect(r.estado, EstadoMateria.reprobada);
      expect(r.nombre, 'Curso libre');
      expect(r.notaFinal, 290);
      expect(r.materiaPensumId, isNull);
    });
  });
}
