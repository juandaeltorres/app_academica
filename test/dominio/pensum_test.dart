import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/pensum.dart';

/// El archivo real que viene con la app.
String archivoItm() =>
    File('assets/pensums/pensum-itm-ingenieria-sistemas.json')
        .readAsStringSync();

/// Un pensum pequeño y válido: TEC (5 créditos) y ING (incluye TEC, 10).
Map<String, dynamic> pensumMinimo() => {
      'formatoVersion': 1,
      'institucion': 'U',
      'programa': 'Programa',
      'pensum': '1',
      'areas': [
        {'id': 'A', 'nombre': 'Área A'},
      ],
      'ciclos': [
        {
          'id': 'TEC',
          'nombre': 'Tecnología',
          'creditosTotales': 5,
          'incluye': ['TEC'],
        },
        {
          'id': 'ING',
          'nombre': 'Ingeniería',
          'creditosTotales': 10,
          'incluye': ['TEC', 'ING'],
        },
      ],
      'materias': [
        materia('m1', nivel: 1, creditos: 2),
        materia('m2', nivel: 2, creditos: 3),
        materia('p1', nivel: null, creditos: 1, ciclo: 'ING', tipo: 'propedeutica'),
        materia('m3', nivel: 3, creditos: 4, ciclo: 'ING'),
      ],
    };

Map<String, dynamic> materia(
  String id, {
  int? nivel = 1,
  int creditos = 2,
  String ciclo = 'TEC',
  String tipo = 'obligatoria',
  String area = 'A',
}) =>
    {
      'id': id,
      'codigo': null,
      'nombre': 'Materia $id',
      'nivel': nivel,
      'creditos': creditos,
      'area': area,
      'tipo': tipo,
      'ciclo': ciclo,
      'prerrequisitos': <String>[],
      'correquisitos': <String>[],
    };

/// Los errores que da leer [datos]; vacío si lo lee bien.
List<String> erroresDe(Object datos) {
  try {
    leerPensumJson(datos is String ? datos : jsonEncode(datos));
    return const [];
  } on PensumInvalido catch (e) {
    return e.errores;
  }
}

void main() {
  group('pensum del ITM incluido en la app', () {
    late PensumImportado itm;
    setUpAll(() => itm = leerPensumJson(archivoItm()));

    test('datos del programa', () {
      expect(itm.pensum.programa, 'Ingeniería de Sistemas');
      expect(itm.pensum.version, '4');
      expect(itm.pensum.formatoVersion, 1);
      expect(itm.pensum.areas.length, 4);
      expect(itm.pensum.ciclos.map((c) => c.id), ['TEC', 'ING']);
      expect(itm.pensum.ciclo('ING')!.incluye, ['TEC', 'ING']);
    });

    test('57 materias, en el orden del archivo y sin códigos aún', () {
      expect(itm.materias.length, 57);
      expect(itm.materias.first.clave, 'matematicas-basicas');
      expect(itm.materias.last.clave, 'electiva-2');
      expect(itm.materias.map((m) => m.orden), List.generate(57, (i) => i));
      expect(itm.materias.every((m) => m.codigo == null), isTrue);
    });

    test('créditos por ciclo: Tecnología 92 e Ingeniería 169', () {
      expect(creditosPorCiclo(itm.pensum.ciclos, itm.materias),
          {'TEC': 92, 'ING': 169});
    });

    test('créditos acumulados por nivel (D-015)', () {
      final t = creditosAcumuladosPorNivel(itm.materias);
      expect(t.map((x) => x.nivel), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
      expect(t.map((x) => x.acumulado),
          [13, 29, 46, 60, 78, 92, 119, 135, 154, 169]);
    });

    test('las 4 propedéuticas no tienen nivel y suman 13 créditos', () {
      final prop = itm.materias
          .where((m) => m.tipo == TipoMateriaPensum.propedeutica)
          .toList();
      expect(prop.length, 4);
      expect(prop.every((m) => m.nivel == null && m.ciclo == 'ING'), isTrue);
      expect(prop.fold(0, (s, m) => s + m.creditos), 13);
    });

    test('lee las horas semanales', () {
      final logica =
          itm.materias.firstWhere((m) => m.clave == 'logica-programacion');
      expect(logica.horasPresenciales, 6);
      expect(logica.horasIndependientes, 9);
    });
  });

  group('leerPensumJson', () {
    test('un pensum mínimo válido', () {
      final p = leerPensumJson(jsonEncode(pensumMinimo()));
      expect(p.materias.length, 4);
      expect(p.pensum.areas, {'A': 'Área A'});
      expect(p.materias[2].nivel, isNull);
    });

    test('ignora prerrequisitos y correquisitos, aunque no existan (D-029)',
        () {
      final datos = pensumMinimo();
      (datos['materias'] as List)[1]['prerrequisitos'] = ['no-existe'];
      (datos['materias'] as List)[1]['correquisitos'] = ['tampoco'];
      expect(erroresDe(datos), isEmpty);
    });

    test('código vacío queda como null; con texto se conserva', () {
      final datos = pensumMinimo();
      (datos['materias'] as List)[0]['codigo'] = '  ';
      (datos['materias'] as List)[1]['codigo'] = 'MAT-101';
      final p = leerPensumJson(jsonEncode(datos));
      expect(p.materias[0].codigo, isNull);
      expect(p.materias[1].codigo, 'MAT-101');
    });

    test('texto que no es JSON', () {
      expect(erroresDe('{esto no es json'),
          ['El archivo no es un JSON válido.']);
      expect(erroresDe('[1, 2]'),
          ['El archivo no tiene la forma de un pensum.']);
    });

    test('formatoVersion faltante o no soportado', () {
      expect(erroresDe(pensumMinimo()..remove('formatoVersion')),
          ['Falta "formatoVersion".']);
      expect(erroresDe(pensumMinimo()..['formatoVersion'] = 2).single,
          contains('formato 2 no está soportado'));
    });

    test('ids de materia repetidos', () {
      final datos = pensumMinimo();
      (datos['materias'] as List).add(materia('m1', nivel: 3, creditos: 1));
      expect(erroresDe(datos), contains('La materia "m1" está repetida.'));
    });

    test('ciclo y área repetidos', () {
      final datos = pensumMinimo();
      (datos['areas'] as List).add({'id': 'A', 'nombre': 'Otra'});
      (datos['ciclos'] as List).add({
        'id': 'TEC',
        'nombre': 'Otra',
        'creditosTotales': 1,
        'incluye': ['TEC'],
      });
      final errores = erroresDe(datos);
      expect(errores, contains('El área "A" está repetida.'));
      expect(errores, contains('El ciclo "TEC" está repetido.'));
    });

    test('créditos de un ciclo que no cuadran', () {
      final datos = pensumMinimo();
      (datos['ciclos'] as List)[0]['creditosTotales'] = 6;
      expect(erroresDe(datos),
          ['El ciclo TEC suma 5 créditos y debería sumar 6.']);
    });

    test('área, ciclo o tipo que no existen', () {
      final datos = pensumMinimo();
      (datos['materias'] as List)
        ..add(materia('x1', area: 'Z'))
        ..add(materia('x2', ciclo: 'MED'))
        ..add(materia('x3', tipo: 'libre'));
      final errores = erroresDe(datos);
      expect(errores, contains('Materia "x1": el área "Z" no existe.'));
      expect(errores, contains('Materia "x2": el ciclo "MED" no existe.'));
      expect(errores.any((e) => e.contains('el tipo "libre" no existe')),
          isTrue);
    });

    test('un ciclo que incluye otro que no existe', () {
      final datos = pensumMinimo();
      (datos['ciclos'] as List)[1]['incluye'] = ['TEC', 'ING', 'MED'];
      expect(erroresDe(datos),
          contains('Ciclo ING: incluye el ciclo "MED", que no existe.'));
    });

    test('créditos en 0 y nivel en 0 no valen', () {
      final datos = pensumMinimo();
      (datos['materias'] as List)[0]['creditos'] = 0;
      (datos['materias'] as List)[1]['nivel'] = 0;
      final errores = erroresDe(datos);
      expect(errores,
          contains('Materia "m1": "creditos" debe ser un entero desde 1.'));
      expect(errores,
          contains('Materia "m2": "nivel" debe ser un entero desde 1.'));
    });

    test('materia sin nombre', () {
      final datos = pensumMinimo();
      (datos['materias'] as List)[0].remove('nombre');
      expect(erroresDe(datos), contains('Materia "m1": falta "nombre".'));
    });
  });

  group('creditosAcumuladosPorNivel', () {
    test('la propedéutica se suma al primer nivel de su ciclo', () {
      final p = leerPensumJson(jsonEncode(pensumMinimo()));
      // Nivel 1: 2; nivel 2: 3; nivel 3 (primero de ING): 4 + 1 de p1.
      expect(creditosAcumuladosPorNivel(p.materias).map((x) => x.acumulado),
          [2, 5, 10]);
    });

    test('sin materias, sin niveles', () {
      expect(creditosAcumuladosPorNivel(const []), isEmpty);
    });
  });

  test('ciclos y áreas ida y vuelta como texto', () {
    final p = leerPensumJson(archivoItm()).pensum;
    final ciclos = ciclosDesdeJson(ciclosAJson(p.ciclos));
    expect(ciclos.map((c) => c.id), ['TEC', 'ING']);
    expect(ciclos.map((c) => c.creditosTotales), [92, 169]);
    expect(ciclos[0].version, '1');
    expect(ciclos[1].incluye, ['TEC', 'ING']);
    expect(areasDesdeJson(areasAJson(p.areas)), p.areas);
  });

  group('corregir una materia del pensum (punto 4)', () {
    late List<MateriaPensum> todas;
    late List<CicloPensum> ciclos;
    setUp(() {
      final p = leerPensumJson(archivoItm());
      ciclos = p.pensum.ciclos;
      todas = [
        for (final m in p.materias)
          MateriaPensum(
            id: m.orden + 1,
            clave: m.clave,
            codigo: m.clave == 'calculo-integral' ? 'XRCI03' : null,
            nombre: m.nombre,
            nivel: m.nivel,
            creditos: m.creditos,
            area: m.area,
            tipo: m.tipo,
            ciclo: m.ciclo,
            orden: m.orden,
          ),
      ];
    });
    MateriaPensum de(String clave) => todas.firstWhere((m) => m.clave == clave);

    test('corregida limpia el código vacío y conserva lo demás', () {
      final m = de('cts').corregida(
          nombre: '  CTS  ', codigo: '  ', creditos: 2, nivel: 4);
      expect(m.nombre, 'CTS');
      expect(m.codigo, isNull);
      expect(m.id, de('cts').id);
      expect(m.clave, 'cts');
      expect(m.ciclo, 'TEC');
    });

    test('un cambio que mantiene los totales no da errores ni avisos', () {
      final m = de('cts').corregida(
          nombre: 'Ciencia, Tecnología y Sociedad',
          codigo: 'XRCTS02',
          creditos: 2,
          nivel: 4);
      final v = validarMateriaPensum(m, todas: todas, ciclos: ciclos);
      expect(v.errores, isEmpty);
      expect(v.avisos, isEmpty);
    });

    test('errores: nombre vacío, créditos fuera de rango y nivel 0', () {
      final m = de('cts')
          .corregida(nombre: ' ', codigo: null, creditos: 31, nivel: 0);
      expect(validarMateriaPensum(m, todas: todas, ciclos: ciclos).errores, [
        'El nombre es obligatorio.',
        'Los créditos deben estar entre 1 y 30.',
        'El nivel debe ser 1 o mayor.',
      ]);
    });

    test('código repetido (sin importar mayúsculas) es error', () {
      final m = de('cts')
          .corregida(nombre: 'CTS', codigo: 'xrci03', creditos: 2, nivel: 4);
      expect(validarMateriaPensum(m, todas: todas, ciclos: ciclos).errores,
          ['El código xrci03 ya es de Cálculo Integral.']);
    });

    test('la misma materia puede conservar su código', () {
      final m = de('calculo-integral').corregida(
          nombre: 'Cálculo Integral', codigo: 'XRCI03', creditos: 3, nivel: 3);
      expect(
          validarMateriaPensum(m, todas: todas, ciclos: ciclos).errores, isEmpty);
    });

    test('avisa si un ciclo deja de sumar su total', () {
      final m = de('cts')
          .corregida(nombre: 'CTS', codigo: null, creditos: 3, nivel: 4);
      expect(validarMateriaPensum(m, todas: todas, ciclos: ciclos).avisos, [
        'Tecnología en Desarrollo de Software sumaría 93 créditos y su total '
            'es 92.',
        'Ingeniería de Sistemas sumaría 170 créditos y su total es 169.',
      ]);
    });

    test('cambiar el nivel cambia los umbrales de D-015', () {
      // Estadística General (3 créditos) pasa del nivel 4 al 3.
      final m = de('estadistica-general')
          .corregida(nombre: 'Estadística General', codigo: null, creditos: 3,
              nivel: 3);
      final t = creditosAcumuladosPorNivel(conMateriaCorregida(todas, m));
      expect(t.map((x) => x.acumulado).take(4), [13, 29, 49, 60]);
    });
  });
}
