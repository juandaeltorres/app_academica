import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/recordatorio.dart';
import 'package:app_academica/dominio/tarea_evento.dart';

TareaEvento tarea({String titulo = 'Taller 3', int? hora}) => TareaEvento(
      titulo: titulo,
      fecha: DateTime(2026, 11, 5),
      hora: hora,
    );

void main() {
  test('valores por defecto', () {
    final t = tarea();
    expect(t.tipo, TipoTarea.tarea);
    expect(t.estado, EstadoTarea.pendiente);
    expect(t.avisos, ModoAvisos.global);
    expect(t.materiaId, isNull);
    expect(t.descripcion, '');
    expect(t.hecha, isFalse);
  });

  group('validar', () {
    test('una tarea normal es válida, con o sin hora', () {
      expect(tarea().esValida, isTrue);
      expect(tarea(hora: 0).esValida, isTrue);
      expect(tarea(hora: 1439).esValida, isTrue);
    });

    test('el título es obligatorio', () {
      expect(tarea(titulo: '').validar(), {ErrorTarea.tituloVacio});
      expect(tarea(titulo: '   ').validar(), {ErrorTarea.tituloVacio});
    });

    test('la hora debe estar dentro del día', () {
      expect(tarea(hora: -1).validar(), {ErrorTarea.horaFueraDeRango});
      expect(tarea(hora: 1440).validar(), {ErrorTarea.horaFueraDeRango});
    });

    test('puede tener los dos errores', () {
      expect(tarea(titulo: '', hora: 2000).validar(),
          {ErrorTarea.tituloVacio, ErrorTarea.horaFueraDeRango});
    });
  });

  group('momento', () {
    test('sin hora es el inicio del día', () {
      expect(tarea().momento, DateTime(2026, 11, 5));
    });

    test('con hora suma los minutos', () {
      expect(tarea(hora: 14 * 60 + 30).momento,
          DateTime(2026, 11, 5, 14, 30));
    });

    test('ignora la hora que traiga el DateTime de la fecha', () {
      final t = TareaEvento(
          titulo: 'x', fecha: DateTime(2026, 11, 5, 23, 59), hora: 60);
      expect(t.momento, DateTime(2026, 11, 5, 1, 0));
    });
  });

  test('soloDia quita la hora', () {
    expect(soloDia(DateTime(2026, 11, 3, 15, 40, 12)), DateTime(2026, 11, 3));
  });

  test('hecha', () {
    final t = TareaEvento(
        titulo: 'x', fecha: DateTime(2026, 11, 5), estado: EstadoTarea.hecha);
    expect(t.hecha, isTrue);
  });
}
