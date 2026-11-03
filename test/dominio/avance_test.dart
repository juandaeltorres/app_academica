import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/avance.dart';
import 'package:app_academica/dominio/materia.dart';
import 'package:app_academica/dominio/pensum.dart';

/// El pensum del ITM con ids (id = orden + 1).
final itm = leerPensumJson(
  File('assets/pensums/pensum-itm-ingenieria-sistemas.json').readAsStringSync(),
);
final pensum = [
  for (final m in itm.materias)
    MateriaPensum(
      id: m.orden + 1,
      pensumId: 1,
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
final umbrales = creditosAcumuladosPorNivel(pensum);

const activo = 1;
var _id = 0;

/// Un intento vinculado a [clave] (o fuera del pensum si [clave] es null).
Materia intento(
  String? clave, {
  EstadoMateria estado = EstadoMateria.aprobada,
  int semestre = 2,
  int? nota,
  int? creditos,
}) =>
    Materia(
      id: ++_id,
      semestreId: semestre,
      nombre: clave ?? 'Fuera',
      creditos: creditos ?? (clave == null ? 2 : mp(clave).creditos),
      color: 0,
      estado: estado,
      notaFinal: nota ??
          (estado == EstadoMateria.aprobada
              ? 400
              : estado == EstadoMateria.reprobada
                  ? 200
                  : null),
      materiaPensumId: clave == null ? null : mp(clave).id,
    );

Materia enCurso(String? clave, {int semestre = activo, int? creditos}) =>
    intento(clave,
        estado: EstadoMateria.enCurso, semestre: semestre, creditos: creditos);

/// Las de los niveles indicados, aprobadas.
List<Materia> aprobadasDeNiveles(Set<int> niveles) => [
      for (final m in pensum)
        if (niveles.contains(m.nivel)) intento(m.clave),
    ];

/// Tu caso real: 2025-2 (nivel 1) y 2026-1 (nivel 2) aprobados; 2026-2 en
/// curso con 5 materias (17 créditos).
List<Materia> casoReal() => [
      ...aprobadasDeNiveles({1, 2}),
      enCurso('calculo-integral'),
      enCurso('estructura-datos'),
      enCurso('fisica-mecanica'),
      enCurso('fundamentacion-ambiental'),
      enCurso('fundamentos-bd'),
    ];

void main() {
  group('estadosDelPensum', () {
    test('aprobada, cursando y pendiente', () {
      final e = estadosDelPensum(pensum, casoReal(), semestreActivoId: activo);
      expect(e[mp('matematicas-basicas').id], EstadoPensum.aprobada);
      expect(e[mp('calculo-integral').id], EstadoPensum.cursando);
      expect(e[mp('estadistica-general').id], EstadoPensum.pendiente);
      expect(e.values.where((x) => x == EstadoPensum.aprobada).length, 10);
      expect(e.values.where((x) => x == EstadoPensum.cursando).length, 5);
      expect(e.length, 57);
    });

    test('reprobada o cancelada sola queda pendiente; aprobada manda', () {
      final e = estadosDelPensum(pensum, [
        intento('cts', estado: EstadoMateria.reprobada),
        intento('ingles-1', estado: EstadoMateria.cancelada),
        intento('redes-lan', estado: EstadoMateria.reprobada),
        intento('redes-lan'),
        enCurso('redes-lan'),
      ], semestreActivoId: activo);
      expect(e[mp('cts').id], EstadoPensum.pendiente);
      expect(e[mp('ingles-1').id], EstadoPensum.pendiente);
      expect(e[mp('redes-lan').id], EstadoPensum.aprobada);
    });

    test('en curso de otro semestre (no activo) no es "cursando"', () {
      final e = estadosDelPensum(pensum, [enCurso('cts', semestre: 9)],
          semestreActivoId: activo);
      expect(e[mp('cts').id], EstadoPensum.pendiente);
    });
  });

  group('avance por ciclo', () {
    test('tu caso: Tecnología 29/92 (31.5 %) e Ingeniería 29/169 (17.2 %)',
        () {
      final r = resumirAvance(
          pensum: itm.pensum,
          materiasPensum: pensum,
          materias: casoReal(),
          semestreActivoId: activo);
      final tec = r.ciclos[0];
      final ing = r.ciclos[1];
      expect((tec.aprobados, tec.enCurso, tec.total), (29, 17, 92));
      expect(tec.porcentaje, '31.5 %');
      expect((ing.aprobados, ing.enCurso, ing.total), (29, 17, 169));
      expect(ing.porcentaje, '17.2 %');
      expect(r.actual!.ciclo.id, 'TEC');
    });

    test('una materia repetida y aprobada cuenta una vez', () {
      final e = estadosDelPensum(pensum, [
        intento('cts', estado: EstadoMateria.reprobada),
        intento('cts'),
        intento('cts'),
      ]);
      final tec = avancePorCiclo(itm.pensum.ciclos, pensum, e).first;
      expect(tec.aprobados, 2);
    });

    test('con la tecnología completa, el ciclo actual es Ingeniería', () {
      final e = estadosDelPensum(pensum, [
        for (final m in pensum)
          if (m.ciclo == 'TEC') intento(m.clave),
      ]);
      final ciclos = avancePorCiclo(itm.pensum.ciclos, pensum, e);
      expect(ciclos.first.completo, isTrue);
      expect(ciclos.first.porcentaje, '100.0 %');
      expect(cicloActual(ciclos)!.ciclo.id, 'ING');
    });

    test('porcentaje con mitad hacia arriba', () {
      const c = CicloPensum(
          id: 'X', nombre: 'X', creditosTotales: 8, incluye: ['X']);
      expect(const AvanceCiclo(ciclo: c, aprobados: 1, enCurso: 0).porcentaje,
          '12.5 %');
      expect(const AvanceCiclo(ciclo: c, aprobados: 0, enCurso: 0).porcentaje,
          '0.0 %');
    });
  });

  group('nivel académico (D-015)', () {
    test('ejemplo de D-015: 46 aprobados + 14 en curso = nivel 4', () {
      final materias = [
        ...aprobadasDeNiveles({1, 2, 3}),
        for (final m in pensum)
          if (m.nivel == 4) enCurso(m.clave),
      ];
      final c = creditosParaNivel(materias, semestreActivoId: activo);
      expect(c, (aprobados: 46, enCurso: 14));
      expect(nivelAcademico(umbrales, c.aprobados + c.enCurso), 4);
    });

    test('tu caso: 29 aprobados + 17 en curso = 46 → nivel 3', () {
      final r = resumirAvance(
          pensum: itm.pensum,
          materiasPensum: pensum,
          materias: casoReal(),
          semestreActivoId: activo);
      expect(r.creditos, (aprobados: 29, enCurso: 17));
      expect(r.nivel, 3);
      expect(r.umbralDelNivel, 46);
      expect(r.creditosNivel, 46);
    });

    test('repetición: la reprobada no suma y la aprobada suma una vez', () {
      final c = creditosParaNivel([
        intento('calculo-diferencial', estado: EstadoMateria.reprobada),
        intento('calculo-diferencial'),
        intento('calculo-diferencial'),
      ]);
      expect(c.aprobados, 3);
    });

    test('repetir en curso una reprobada sí cuenta como en curso', () {
      final c = creditosParaNivel([
        intento('calculo-integral', estado: EstadoMateria.reprobada),
        enCurso('calculo-integral'),
      ], semestreActivoId: activo);
      expect(c, (aprobados: 0, enCurso: 3));
    });

    test('cancelada no suma', () {
      final c = creditosParaNivel([
        intento('cts', estado: EstadoMateria.cancelada, semestre: activo),
        enCurso('ingles-1'),
      ], semestreActivoId: activo);
      expect(c, (aprobados: 0, enCurso: 2));
    });

    test('fuera del pensum suma (aprobada y en curso)', () {
      final c = creditosParaNivel([
        intento(null, creditos: 2),
        intento(null, creditos: 3),
        enCurso(null, creditos: 1),
      ], semestreActivoId: activo);
      expect(c, (aprobados: 5, enCurso: 1));
    });

    test('en curso de una materia ya aprobada no cuenta dos veces', () {
      final c = creditosParaNivel([
        intento('cts'),
        enCurso('cts'),
      ], semestreActivoId: activo);
      expect(c, (aprobados: 2, enCurso: 0));
    });

    test('en curso de otro semestre no suma', () {
      final c = creditosParaNivel([enCurso('cts', semestre: 9)],
          semestreActivoId: activo);
      expect(c.enCurso, 0);
    });

    test('bordes: 0 créditos es nivel 1; más que el total, el último', () {
      expect(nivelAcademico(umbrales, 0), 1);
      expect(nivelAcademico(umbrales, 13), 1);
      expect(nivelAcademico(umbrales, 14), 2);
      expect(nivelAcademico(umbrales, 92), 6);
      expect(nivelAcademico(umbrales, 93), 7);
      expect(nivelAcademico(umbrales, 169), 10);
      expect(nivelAcademico(umbrales, 200), 10);
      expect(nivelAcademico(const [], 50), 1);
    });
  });

  test('notasAprobadas toma la mejor nota aprobada', () {
    final n = notasAprobadas([
      intento('cts', nota: 350),
      intento('cts', nota: 420),
      intento('ingles-1', estado: EstadoMateria.reprobada),
    ]);
    expect(n, {mp('cts').id: 420});
  });

  test('fuera del pensum: aprobadas y en curso del semestre activo', () {
    final r = resumirAvance(
      pensum: itm.pensum,
      materiasPensum: pensum,
      materias: [
        intento(null),
        enCurso(null),
        intento(null, estado: EstadoMateria.reprobada),
      ],
      semestreActivoId: activo,
    );
    expect(r.fueraDelPensum.length, 2);
  });
}
