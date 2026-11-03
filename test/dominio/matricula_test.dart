import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/avance.dart';
import 'package:app_academica/dominio/bloque_horario.dart';
import 'package:app_academica/dominio/materia.dart';
import 'package:app_academica/dominio/matricula.dart';
import 'package:app_academica/dominio/pensum.dart';
import 'package:app_academica/dominio/semestre.dart';

final pensum = [
  for (final m in leerPensumJson(
    File('assets/pensums/pensum-itm-ingenieria-sistemas.json')
        .readAsStringSync(),
  ).materias)
    MateriaPensum(
      id: m.orden + 1,
      clave: m.clave,
      nombre: m.nombre,
      nivel: m.nivel,
      creditos: m.creditos,
      area: m.area,
      tipo: m.tipo,
      ciclo: m.ciclo,
      orden: m.orden,
    ),
];
MateriaPensum mp(String clave) => pensum.firstWhere((m) => m.clave == clave);

const s2025_2 = Semestre(id: 2, nombre: '2025-2');
const s2026_1 = Semestre(id: 3, nombre: '2026-1');
const s2026_2 = Semestre(id: 1, nombre: '2026-2', activo: true);
const semestres = [s2026_2, s2025_2, s2026_1];

Materia intento(String clave, int semestre,
        [EstadoMateria estado = EstadoMateria.aprobada]) =>
    Materia(
      semestreId: semestre,
      nombre: mp(clave).nombre,
      creditos: mp(clave).creditos,
      color: 0,
      estado: estado,
      notaFinal: estado == EstadoMateria.aprobada
          ? 400
          : estado == EstadoMateria.reprobada
              ? 250
              : null,
      materiaPensumId: mp(clave).id,
    );

const actuales = [
  'calculo-integral',
  'estructura-datos',
  'fisica-mecanica',
  'fundamentacion-ambiental',
  'fundamentos-bd',
];

/// Tu caso: niveles 1 y 2 aprobados; 2026-2 activo con 5 en curso.
List<Materia> casoReal({bool cerrar2026_2 = false}) => [
      for (final m in pensum)
        if (m.nivel == 1) intento(m.clave, 2),
      for (final m in pensum)
        if (m.nivel == 2) intento(m.clave, 3),
      for (final c in actuales)
        intento(c, 1,
            cerrar2026_2 ? EstadoMateria.aprobada : EstadoMateria.enCurso),
    ];

List<MateriaMatricula> delNivel(int nivel) => [
      for (final m in pensum)
        if (m.nivel == nivel) MateriaMatricula.delPensum(m),
    ];

void main() {
  group('siguientePeriodo', () {
    final hoy = DateTime(2026, 11, 2);
    test('después de 2026-2 viene 2027-1, y de 2026-1, 2026-2', () {
      expect(siguientePeriodo(['2026-2', '2025-2', '2026-1'], hoy: hoy),
          '2027-1');
      expect(siguientePeriodo(['2025-2', '2026-1'], hoy: hoy), '2026-2');
    });

    test('acepta "2026 - 2" e ignora nombres raros', () {
      expect(siguientePeriodo(['2026 - 2', 'Vacaciones'], hoy: hoy), '2027-1');
    });

    test('sin periodos, el de hoy', () {
      expect(siguientePeriodo(const [], hoy: hoy), '2026-2');
      expect(siguientePeriodo(['Curso'], hoy: DateTime(2027, 3, 1)), '2027-1');
    });
  });

  group('errorPeriodo', () {
    test('vacío y repetido (con o sin espacios)', () {
      expect(errorPeriodo('  ', const []), contains('Escribe el nombre'));
      expect(errorPeriodo('2026-2', ['2026 - 2']),
          'Ya existe el semestre 2026 - 2.');
      expect(errorPeriodo('2027-1', ['2026-2']), isNull);
    });
  });

  group('opcionesMatricula', () {
    test('tu caso: 42 pendientes, sin aprobadas ni en curso', () {
      final materias = casoReal();
      final estados =
          estadosDelPensum(pensum, materias, semestreActivoId: s2026_2.id);
      final o = opcionesMatricula(pensum, materias, estados);
      expect(o.length, 57 - 10 - 5);
      expect(o.any((x) => x.materia.clave == 'calculo-integral'), isFalse);
      expect(o.any((x) => x.materia.clave == 'matematicas-basicas'), isFalse);
      expect(o.first.materia.clave, 'estadistica-general');
      expect(o.every((x) => !x.repetir), isTrue);
    });

    test('las reprobadas van primero, para repetir', () {
      final materias = [
        intento('matematicas-basicas', 2),
        intento('cts', 2, EstadoMateria.reprobada),
        intento('ingles-1', 2, EstadoMateria.cancelada),
      ];
      final estados = estadosDelPensum(pensum, materias);
      final o = opcionesMatricula(pensum, materias, estados);
      expect(o.first.materia.clave, 'cts');
      expect(o.first.repetir, isTrue);
      expect(o.where((x) => x.repetir).length, 1);
      // Cancelada sola: pendiente normal, no "para repetir".
      final ingles = o.firstWhere((x) => x.materia.clave == 'ingles-1');
      expect(ingles.repetir, isFalse);
      expect(o.any((x) => x.materia.clave == 'matematicas-basicas'), isFalse);
    });
  });

  group('resumenMatricula (nivel resultante, D-015)', () {
    test('ejemplo de D-015: 46 aprobados + 14 matriculados = nivel 4', () {
      final r = resumenMatricula(
        elegidas: delNivel(4),
        materias: casoReal(cerrar2026_2: true),
        pensum: pensum,
        semestres: semestres,
        activo: true,
      );
      expect(r.creditos, 14);
      expect(r.creditosNivel, (aprobados: 46, enCurso: 14));
      expect(r.nivelAntes, 3);
      expect(r.nivel, 4);
      expect(r.avisos, isEmpty);
    });

    test('si 2026-2 sigue en curso, avisa y sus créditos no cuentan', () {
      final r = resumenMatricula(
        elegidas: delNivel(4),
        materias: casoReal(),
        pensum: pensum,
        semestres: semestres,
        activo: true,
      );
      expect(r.creditosNivel, (aprobados: 29, enCurso: 14));
      expect(r.nivel, 3);
      expect(r.avisos.single,
          '2026-2 aún tiene 5 materias en curso: ciérralas con su nota final '
          'para que cuenten como aprobadas.');
    });

    test('si no queda activo, el nivel no cambia y se avisa', () {
      final r = resumenMatricula(
        elegidas: delNivel(4),
        materias: casoReal(),
        pensum: pensum,
        semestres: semestres,
        activo: false,
      );
      expect(r.nivel, r.nivelAntes);
      expect(r.creditos, 14);
      expect(r.avisos.single, contains('no quedará activo'));
    });

    test('fuera del pensum suma créditos; sin materias, avisa', () {
      final r = resumenMatricula(
        elegidas: const [MateriaMatricula(nombre: 'Curso libre', creditos: 3)],
        materias: casoReal(cerrar2026_2: true),
        pensum: pensum,
        semestres: semestres,
        activo: true,
      );
      expect(r.creditosNivel, (aprobados: 46, enCurso: 3));
      final vacio = resumenMatricula(
        elegidas: const [],
        materias: casoReal(cerrar2026_2: true),
        pensum: pensum,
        semestres: semestres,
        activo: true,
      );
      expect(vacio.avisos.single, contains('quedará vacío'));
    });

    test('repetir una reprobada cuenta en curso', () {
      final r = resumenMatricula(
        elegidas: [MateriaMatricula.delPensum(mp('cts'))],
        materias: [intento('cts', 2, EstadoMateria.reprobada)],
        pensum: pensum,
        semestres: const [s2025_2],
        activo: true,
      );
      expect(r.creditosNivel, (aprobados: 0, enCurso: 2));
    });
  });

  test('errorMateriaFuera', () {
    expect(errorMateriaFuera(' ', 2), 'Escribe el nombre de la materia.');
    expect(errorMateriaFuera('X', null), contains('entre 1 y 30'));
    expect(errorMateriaFuera('X', 31), contains('entre 1 y 30'));
    expect(errorMateriaFuera('Curso', 2), isNull);
  });

  group('choquesMatricula (punto 5b)', () {
    BloqueHorario clase(int dia, String inicio, String fin) {
      int m(String h) =>
          int.parse(h.split(':')[0]) * 60 + int.parse(h.split(':')[1]);
      return BloqueHorario(materiaId: 0, dia: dia, inicio: m(inicio), fin: m(fin));
    }

    final fisica = MateriaMatricula.delPensum(mp('fisica-mecanica'))
        .conDocenteYClases('Mateo', [clase(2, '18:00', '20:00')]);
    final estructura = MateriaMatricula.delPensum(mp('estructura-datos'))
        .conDocenteYClases('', [clase(2, '20:00', '22:00')]);
    final calculo = MateriaMatricula.delPensum(mp('calculo-integral'))
        .conDocenteYClases('', [clase(2, '19:00', '21:00')]);

    test('terminar cuando el otro empieza no es choque', () {
      expect(choquesMatricula([fisica, estructura]), isEmpty);
    });

    test('cada choque una vez, con nombres y horas', () {
      final c = choquesMatricula([fisica, estructura, calculo]);
      expect(c, [
        'Física Mecánica y Laboratorio (Mar 18:00 – 20:00) y '
            'Cálculo Integral (Mar 19:00 – 21:00)',
        'Cálculo Integral (Mar 19:00 – 21:00) y '
            'Estructura de Datos (Mar 20:00 – 22:00)',
      ]);
    });

    test('una materia puede chocar consigo misma', () {
      final doble = MateriaMatricula(nombre: 'Curso', creditos: 2).conDocenteYClases(
          '', [clase(1, '8:00', '10:00'), clase(1, '9:00', '11:00')]);
      expect(choquesMatricula([doble]).single,
          'Curso (Lun 8:00 – 10:00) y Curso (Lun 9:00 – 11:00)');
    });

    test('el resumen avisa los choques; el docente se guarda sin espacios',
        () {
      final r = resumenMatricula(
        elegidas: [fisica, calculo],
        materias: casoReal(cerrar2026_2: true),
        pensum: pensum,
        semestres: semestres,
        activo: true,
      );
      expect(r.avisos.single, startsWith('Choque de horario: Física'));
      expect(
          MateriaMatricula.delPensum(mp('cts'))
              .conDocenteYClases('  Ana  ', const [])
              .docente,
          'Ana');
    });
  });
}
