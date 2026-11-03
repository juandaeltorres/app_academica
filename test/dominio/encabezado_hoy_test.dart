import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/encabezado_hoy.dart';

void main() {
  group('nombreCarrera', () {
    test('usa el ciclo actual (Tecnología)', () {
      expect(
        nombreCarrera(
          cicloActual: 'Tecnología en Desarrollo de Software',
          programaPerfil: 'Desarrollo de software',
        ),
        'Tecnología en Desarrollo de Software',
      );
    });

    test('al terminar la tecnología pasa a Ingeniería', () {
      expect(
        nombreCarrera(
          cicloActual: 'Ingeniería de Sistemas',
          programaPerfil: 'Desarrollo de software',
        ),
        'Ingeniería de Sistemas',
      );
    });

    test('sin pensum usa el programa del perfil', () {
      expect(
        nombreCarrera(cicloActual: null, programaPerfil: 'Desarrollo de software'),
        'Desarrollo de software',
      );
    });

    test('un ciclo vacío o con espacios cuenta como ausente', () {
      expect(
        nombreCarrera(cicloActual: '   ', programaPerfil: 'Contaduría'),
        'Contaduría',
      );
    });

    test('quita los espacios sobrantes', () {
      expect(nombreCarrera(programaPerfil: '  Ingeniería  '), 'Ingeniería');
    });

    test('sin pensum ni programa no se muestra', () {
      expect(nombreCarrera(), isNull);
      expect(nombreCarrera(cicloActual: '', programaPerfil: '  '), isNull);
    });
  });

  group('resumenAvanceCorto', () {
    test('nivel y promedio', () {
      expect(resumenAvanceCorto(nivel: 3, promedio: '4.1'),
          'Nivel 3 · Promedio 4.1');
    });

    test('solo nivel (sin materias cerradas)', () {
      expect(resumenAvanceCorto(nivel: 1), 'Nivel 1');
    });

    test('solo promedio (sin pensum)', () {
      expect(resumenAvanceCorto(promedio: '4.1'), 'Promedio 4.1');
    });

    test('sin nada', () {
      expect(resumenAvanceCorto(), 'Aún no hay avance para mostrar');
      expect(resumenAvanceCorto(promedio: ' '), 'Aún no hay avance para mostrar');
    });
  });
}
