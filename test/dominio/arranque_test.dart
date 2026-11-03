import 'dart:async';

import 'package:app_academica/dominio/arranque.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pasos falsos que anotan el orden en que corren.
class _Pasos {
  final hechos = <String>[];
  final fallan = <String>{};
  final cuelgan = <String>{};

  Future<void> Function() paso(String nombre) => () async {
        await Future<void>.delayed(Duration.zero);
        if (cuelgan.contains(nombre)) return Completer<void>().future;
        if (fallan.contains(nombre)) throw StateError(nombre);
        hechos.add(nombre);
      };

  PasosArranque get pasos => PasosArranque(
        formatoFechas: paso('fechas'),
        notificaciones: paso('notificaciones'),
        baseDatos: paso('base'),
        pensum: paso('pensum'),
        avisos: paso('avisos'),
        limiteOpcional: const Duration(milliseconds: 50),
      );
}

void main() {
  group('arrancar', () {
    test('corre todos los pasos; pensum y avisos después de la base', () async {
      final p = _Pasos();
      final r = await arrancar(p.pasos);
      expect(r.completo, isTrue);
      expect(p.hechos.toSet(),
          {'fechas', 'notificaciones', 'base', 'pensum', 'avisos'});
      expect(p.hechos.sublist(3), ['pensum', 'avisos']);
    });

    test('fechas, notificaciones y base corren en paralelo', () async {
      final iniciados = <String>[];
      final bloqueo = Completer<void>();
      Future<void> Function() espera(String n) => () async {
            iniciados.add(n);
            await bloqueo.future;
          };
      final f = arrancar(PasosArranque(
        formatoFechas: espera('fechas'),
        notificaciones: espera('notificaciones'),
        baseDatos: espera('base'),
        pensum: () async {},
        avisos: () async {},
      ));
      await Future<void>.delayed(Duration.zero);
      expect(iniciados.toSet(), {'fechas', 'notificaciones', 'base'});
      bloqueo.complete();
      expect((await f).completo, isTrue);
    });

    test('si fallan las notificaciones, abre igual y omite los avisos',
        () async {
      final p = _Pasos()..fallan.add('notificaciones');
      final r = await arrancar(p.pasos);
      expect(r.omitidos, {PasoOmitido.notificaciones, PasoOmitido.avisos});
      expect(p.hechos, isNot(contains('avisos')));
      expect(p.hechos, contains('pensum'));
    });

    test('si las notificaciones se cuelgan, el límite deja abrir la app',
        () async {
      final p = _Pasos()..cuelgan.add('notificaciones');
      final r = await arrancar(p.pasos);
      expect(r.omitidos, {PasoOmitido.notificaciones, PasoOmitido.avisos});
    });

    test('avisa cada paso omitido con su causa', () async {
      final p = _Pasos()
        ..cuelgan.add('notificaciones')
        ..fallan.add('pensum');
      final avisados = <PasoOmitido, Object>{};
      final pasos = p.pasos;
      await arrancar(PasosArranque(
        formatoFechas: pasos.formatoFechas,
        notificaciones: pasos.notificaciones,
        baseDatos: pasos.baseDatos,
        pensum: pasos.pensum,
        avisos: pasos.avisos,
        limiteOpcional: pasos.limiteOpcional,
        alOmitir: (paso, e) => avisados[paso] = e,
      ));
      expect(avisados.keys.toSet(),
          {PasoOmitido.notificaciones, PasoOmitido.pensum});
      expect(avisados[PasoOmitido.notificaciones], isA<TimeoutException>());
      expect(avisados[PasoOmitido.pensum], isA<StateError>());
    });

    test('si falla el pensum o los avisos, abre igual', () async {
      final p = _Pasos()..fallan.addAll({'pensum', 'avisos'});
      final r = await arrancar(p.pasos);
      expect(r.omitidos, {PasoOmitido.pensum, PasoOmitido.avisos});
      expect(r.completo, isFalse);
    });

    test('si se cuelgan los avisos, el límite deja abrir la app', () async {
      final p = _Pasos()..cuelgan.add('avisos');
      final r = await arrancar(p.pasos);
      expect(r.omitidos, {PasoOmitido.avisos});
    });

    test('si falla la base, lanza ArranqueFallido y no sigue', () async {
      final p = _Pasos()..fallan.add('base');
      await expectLater(
        arrancar(p.pasos),
        throwsA(isA<ArranqueFallido>()
            .having((e) => e.mensaje, 'mensaje', mensajeBaseDatos)
            .having((e) => e.causa, 'causa', isA<StateError>())),
      );
      expect(p.hechos, isNot(contains('pensum')));
      expect(p.hechos, isNot(contains('avisos')));
    });

    test('si fallan la base y las fechas, el mensaje es el de la base',
        () async {
      final p = _Pasos()..fallan.addAll({'base', 'fechas'});
      await expectLater(
        arrancar(p.pasos),
        throwsA(isA<ArranqueFallido>()
            .having((e) => e.mensaje, 'mensaje', mensajeBaseDatos)),
      );
    });

    test('si fallan las fechas, lanza ArranqueFallido', () async {
      final p = _Pasos()..fallan.add('fechas');
      await expectLater(
        arrancar(p.pasos),
        throwsA(isA<ArranqueFallido>()
            .having((e) => e.mensaje, 'mensaje', mensajeFechas)),
      );
    });

    test('reintentar después de un fallo de la base funciona', () async {
      final p = _Pasos()..fallan.add('base');
      await expectLater(arrancar(p.pasos), throwsA(isA<ArranqueFallido>()));
      p
        ..fallan.clear()
        ..hechos.clear();
      final r = await arrancar(p.pasos);
      expect(r.completo, isTrue);
      expect(p.hechos, containsAll(['base', 'pensum', 'avisos']));
    });
  });
}
