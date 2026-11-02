import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/recordatorio.dart';

void main() {
  group('validar', () {
    test('los por defecto son válidos y globales', () {
      for (final r in recordatoriosPorDefecto) {
        expect(r.esValido, isTrue);
        expect(r.esGlobal, isTrue);
      }
    });

    test('antes de la hora: de 0 min a 7 días', () {
      expect(const Recordatorio.antes(0).esValido, isTrue);
      expect(const Recordatorio.antes(maxMinutosAntes).esValido, isTrue);
      expect(const Recordatorio.antes(-1).validar(),
          {ErrorRecordatorio.cantidadFueraDeRango});
      expect(const Recordatorio.antes(maxMinutosAntes + 1).validar(),
          {ErrorRecordatorio.cantidadFueraDeRango});
    });

    test('días antes: de 0 a 30 días y hora dentro del día', () {
      expect(const Recordatorio.diasAntes(0, 360).esValido, isTrue);
      expect(const Recordatorio.diasAntes(maxDiasAntes, 0).esValido, isTrue);
      expect(const Recordatorio.diasAntes(1, 1439).esValido, isTrue);
      expect(const Recordatorio.diasAntes(31, 600).validar(),
          {ErrorRecordatorio.cantidadFueraDeRango});
      expect(const Recordatorio.diasAntes(1, 1440).validar(),
          {ErrorRecordatorio.horaFueraDeRango});
      expect(const Recordatorio.diasAntes(1, -5).validar(),
          {ErrorRecordatorio.horaFueraDeRango});
    });

    test('días antes sin hora no es válido', () {
      const r = Recordatorio(
          clase: ClaseRecordatorio.diasAntesALaHora, cantidad: 1);
      expect(r.validar(), {ErrorRecordatorio.horaFaltante});
    });
  });

  group('descripcion', () {
    test('antes de la hora', () {
      expect(const Recordatorio.antes(0).descripcion, 'A la hora del evento');
      expect(const Recordatorio.antes(30).descripcion, '30 min antes');
      expect(const Recordatorio.antes(60).descripcion, '1 hora antes');
      expect(const Recordatorio.antes(90).descripcion, '90 min antes');
      expect(const Recordatorio.antes(120).descripcion, '2 horas antes');
      expect(const Recordatorio.antes(1440).descripcion, '1 día antes');
      expect(const Recordatorio.antes(2880).descripcion, '2 días antes');
    });

    test('días antes a una hora', () {
      expect(const Recordatorio.diasAntes(1, 1140).descripcion,
          '1 día antes a las 19:00');
      expect(const Recordatorio.diasAntes(3, 390).descripcion,
          '3 días antes a las 6:30');
      expect(const Recordatorio.diasAntes(0, 360).descripcion,
          'El mismo día a las 6:00');
    });
  });

  group('recordatoriosEfectivos', () {
    const globales = recordatoriosPorDefecto;
    const propios = [Recordatorio.diasAntes(3, 1080, tareaId: 7)];

    test('global usa los de Configuración', () {
      expect(
        recordatoriosEfectivos(ModoAvisos.global,
            globales: globales, propios: propios),
        globales,
      );
    });

    test('propios reemplazan a los globales, no se suman', () {
      expect(
        recordatoriosEfectivos(ModoAvisos.propios,
            globales: globales, propios: propios),
        propios,
      );
    });

    test('sin avisos no da ninguno', () {
      expect(
        recordatoriosEfectivos(ModoAvisos.ninguno,
            globales: globales, propios: propios),
        isEmpty,
      );
    });

    test('propios con la lista vacía no caen en los globales', () {
      expect(
        recordatoriosEfectivos(ModoAvisos.propios,
            globales: globales, propios: const []),
        isEmpty,
      );
    });
  });

  test('máximo de recordatorios por lista', () {
    expect(puedeAgregarRecordatorio(0), isTrue);
    expect(puedeAgregarRecordatorio(maxRecordatorios - 1), isTrue);
    expect(puedeAgregarRecordatorio(maxRecordatorios), isFalse);
  });

  test('copiaPara cambia el dueño y quita el id', () {
    const g = Recordatorio(
        id: 4, clase: ClaseRecordatorio.diasAntesALaHora, cantidad: 1,
        hora: 1140);
    final c = g.copiaPara(evaluacionId: 9);
    expect(c.id, isNull);
    expect(c.evaluacionId, 9);
    expect(c.tareaId, isNull);
    expect(c.esGlobal, isFalse);
    expect(c.clase, g.clase);
    expect(c.cantidad, 1);
    expect(c.hora, 1140);
  });
}
