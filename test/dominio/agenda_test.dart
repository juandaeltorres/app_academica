import 'package:flutter_test/flutter_test.dart';
import 'package:app_academica/dominio/agenda.dart';
import 'package:app_academica/dominio/evaluacion.dart';
import 'package:app_academica/dominio/materia.dart';
import 'package:app_academica/dominio/tarea_evento.dart';

const calculo = Materia(
    id: 1, semestreId: 1, nombre: 'Cálculo', creditos: 3, color: 0xFF6A4BC4);
const fisica = Materia(
    id: 2, semestreId: 1, nombre: 'Física', creditos: 4, color: 0xFFB03A7A);
const cancelada = Materia(
    id: 3,
    semestreId: 1,
    nombre: 'Inglés',
    creditos: 2,
    color: 0xFF00838F,
    estado: EstadoMateria.cancelada);
const aprobada = Materia(
    id: 4,
    semestreId: 0,
    nombre: 'Lógica',
    creditos: 3,
    color: 0xFF455A64,
    estado: EstadoMateria.aprobada);
const materias = [calculo, fisica, cancelada, aprobada];

/// "Hoy" en todas las pruebas: lunes 2 de noviembre de 2026.
final hoy = DateTime(2026, 11, 2, 10, 30);

TareaEvento tarea(
  String titulo,
  int dia, {
  int? hora,
  int? materiaId,
  bool hecha = false,
  int mes = 11,
}) =>
    TareaEvento(
      titulo: titulo,
      fecha: DateTime(2026, mes, dia),
      hora: hora,
      materiaId: materiaId,
      estado: hecha ? EstadoTarea.hecha : EstadoTarea.pendiente,
    );

List<String> titulos(Iterable<ItemAgenda> items) =>
    [for (final i in items) i.titulo];

void main() {
  group('apareceEnAgenda (D-014)', () {
    final porId = {for (final m in materias) m.id!: m};

    test('sin materia siempre aparece', () {
      expect(apareceEnAgenda(null, porId), isTrue);
    });
    test('materia en curso aparece', () {
      expect(apareceEnAgenda(1, porId), isTrue);
    });
    test('materia cancelada o cerrada no aparece', () {
      expect(apareceEnAgenda(3, porId), isFalse);
      expect(apareceEnAgenda(4, porId), isFalse);
    });
    test('materia desconocida no aparece', () {
      expect(apareceEnAgenda(99, porId), isFalse);
    });
  });

  group('itemsAgenda', () {
    test('filtra por estado de la materia y une la materia', () {
      final items = itemsAgenda([
        tarea('Taller', 5, materiaId: 1),
        tarea('Listening', 5, materiaId: 3),
        tarea('Proyecto viejo', 5, materiaId: 4),
        tarea('Pagar matrícula', 6),
      ], materias);
      expect(titulos(items), ['Taller', 'Pagar matrícula']);
      expect(items.first.materia, calculo);
      expect(items.last.materia, isNull);
    });

    test('orden: día, luego con hora por hora, luego sin hora, luego título',
        () {
      final items = itemsAgenda([
        tarea('Sin hora B', 5),
        tarea('Tarde', 5, hora: 900),
        tarea('Otro día', 4),
        tarea('Sin hora A', 5),
        tarea('Mañana temprano', 5, hora: 420),
      ], materias);
      expect(titulos(items), [
        'Otro día',
        'Mañana temprano',
        'Tarde',
        'Sin hora A',
        'Sin hora B',
      ]);
    });
  });

  group('qué cae en un día', () {
    final items = itemsAgenda([
      tarea('A', 5, hora: 600),
      tarea('B', 5),
      tarea('C', 6),
      tarea('D', 5, mes: 12),
    ], materias);

    test('itemsDelDia solo trae ese día (no el mismo número de otro mes)', () {
      expect(titulos(itemsDelDia(items, DateTime(2026, 11, 5))), ['A', 'B']);
      expect(titulos(itemsDelDia(items, DateTime(2026, 11, 7))), isEmpty);
    });

    test('acepta los días en UTC del calendario', () {
      expect(
          titulos(itemsDelDia(items, DateTime.utc(2026, 11, 6))), ['C']);
    });

    test('indexarPorDia coincide con itemsDelDia', () {
      final indice = indexarPorDia(items);
      expect(titulos(indice[claveDia(DateTime(2026, 11, 5))]!), ['A', 'B']);
      expect(titulos(indice[claveDia(DateTime.utc(2026, 12, 5))]!), ['D']);
      expect(indice[claveDia(DateTime(2026, 11, 7))], isNull);
    });
  });

  group('agruparLista', () {
    final items = itemsAgenda([
      tarea('Atrasada vieja', 1, mes: 11),
      tarea('Atrasada', 1, hora: 600),
      tarea('Hoy sin hora', 2),
      tarea('Hoy temprano', 2, hora: 420), // ya pasó la hora, pero es hoy
      tarea('Jueves', 5),
      tarea('Hecha vieja', 1, hecha: true),
      tarea('Hecha futura', 9, hecha: true),
    ], materias);
    final lista = agruparLista(items, hoy);

    test('las pendientes de días pasados van en atrasadas', () {
      expect(titulos(lista.atrasadas), ['Atrasada', 'Atrasada vieja']);
    });

    test('hoy no es atrasado aunque la hora ya pasó', () {
      expect(lista.proximas.first.dia, DateTime(2026, 11, 2));
      expect(titulos(lista.proximas.first.items),
          ['Hoy temprano', 'Hoy sin hora']);
    });

    test('un grupo por día, en orden', () {
      expect([for (final g in lista.proximas) g.dia.day], [2, 5]);
    });

    test('las hechas van aparte, la más reciente primero', () {
      expect(titulos(lista.hechas), ['Hecha futura', 'Hecha vieja']);
    });

    test('sin ítems, todo vacío', () {
      final vacia = agruparLista(const [], hoy);
      expect(vacia.atrasadas, isEmpty);
      expect(vacia.proximas, isEmpty);
      expect(vacia.hechas, isEmpty);
    });
  });

  group('marcasDelDia', () {
    test('un punto por ítem con el color de su materia; sin materia = null',
        () {
      final dia = itemsAgenda([
        tarea('a', 5, materiaId: 1),
        tarea('b', 5),
      ], materias);
      final m = marcasDelDia(dia, hoy);
      expect(m.colores, [calculo.color, null]);
      expect(m.extra, 0);
      expect(m.atrasado, isFalse);
      expect(m.todoHecho, isFalse);
    });

    test('máximo 3 puntos; el resto va en extra', () {
      final dia = itemsAgenda([
        for (var i = 0; i < 5; i++) tarea('t$i', 5, materiaId: 2),
      ], materias);
      final m = marcasDelDia(dia, hoy);
      expect(m.colores.length, maxPuntosDia);
      expect(m.extra, 2);
    });

    test('las pendientes van primero en los puntos', () {
      final dia = itemsAgenda([
        tarea('a hecha', 5, materiaId: 1, hecha: true),
        tarea('b hecha', 5, materiaId: 1, hecha: true),
        tarea('c hecha', 5, materiaId: 1, hecha: true),
        tarea('d pendiente', 5, materiaId: 2),
      ], materias);
      expect(marcasDelDia(dia, hoy).colores.first, fisica.color);
    });

    test('atrasado si hay una pendiente de un día pasado', () {
      final dia = itemsAgenda([tarea('x', 1)], materias);
      expect(marcasDelDia(dia, hoy).atrasado, isTrue);
    });

    test('un día pasado con todo hecho no es atrasado', () {
      final dia = itemsAgenda([tarea('x', 1, hecha: true)], materias);
      final m = marcasDelDia(dia, hoy);
      expect(m.atrasado, isFalse);
      expect(m.todoHecho, isTrue);
    });

    test('día vacío', () {
      final m = marcasDelDia(const [], hoy);
      expect(m.colores, isEmpty);
      expect(m.todoHecho, isFalse);
    });
  });

  group('textos', () {
    test('etiquetaDia', () {
      expect(etiquetaDia(DateTime(2026, 11, 2), hoy),
          'Hoy · lunes 2 de noviembre');
      expect(etiquetaDia(DateTime(2026, 11, 3), hoy),
          'Mañana · martes 3 de noviembre');
      expect(etiquetaDia(DateTime(2026, 11, 1), hoy),
          'Ayer · domingo 1 de noviembre');
      expect(etiquetaDia(DateTime(2026, 11, 5), hoy), 'Jueves 5 de noviembre');
      expect(etiquetaDia(DateTime(2026, 12, 31), hoy),
          'Jueves 31 de diciembre');
    });

    test('detalleItem', () {
      final items = itemsAgenda([
        tarea('a', 5, materiaId: 1, hora: 840),
        tarea('b', 6),
      ], materias);
      expect(detalleItem(items[0]), 'Tarea · Cálculo · 14:00');
      expect(detalleItem(items[1]), 'Tarea');
    });
  });

  group('evaluaciones con fecha (D-025)', () {
    Evaluacion ev(
      int id,
      String nombre, {
      int materiaId = 1,
      int? dia,
      int? hora,
      int? nota,
      int? padreId,
      int? porcentaje = 3000,
    }) =>
        Evaluacion(
          id: id,
          materiaId: materiaId,
          padreId: padreId,
          nombre: nombre,
          porcentaje: porcentaje,
          nota: nota,
          fecha: dia == null ? null : DateTime(2026, 11, dia),
          hora: hora,
        );

    test('solo aparecen las que tienen fecha, de materias en curso', () {
      final items = itemsAgenda(const [], materias, evaluaciones: [
        ev(1, 'Parcial 1', dia: 10),
        ev(2, 'Parcial 2'), // sin fecha
        ev(3, 'Oral', materiaId: 3, dia: 10), // cancelada
        ev(4, 'Final', materiaId: 4, dia: 10), // aprobada
      ]);
      expect(titulos(items), ['Parcial 1']);
      expect(items.single, isA<ItemEvaluacion>());
      expect(items.single.materia, calculo);
    });

    test('se mezclan con las tareas en el orden de la Agenda', () {
      final items = itemsAgenda(
        [tarea('Taller', 10, hora: 600)],
        materias,
        evaluaciones: [ev(1, 'Parcial', dia: 10, hora: 480)],
      );
      expect(titulos(items), ['Parcial', 'Taller']);
      expect(items.first.hora, 480);
    });

    test('una sub-evaluación se nombra con su padre', () {
      final items = itemsAgenda(const [], materias, evaluaciones: [
        ev(1, 'Seguimiento'),
        ev(2, 'Quiz 1', padreId: 1, dia: 6, porcentaje: null),
      ]);
      expect(titulos(items), ['Quiz 1 (Seguimiento)']);
    });

    test('hecha = tiene nota; compuesta = todas sus hijas con nota', () {
      List<ItemAgenda> con(List<Evaluacion> es) =>
          itemsAgenda(const [], materias, evaluaciones: es);

      expect(con([ev(1, 'P', dia: 10)]).single.hecho, isFalse);
      expect(con([ev(1, 'P', dia: 10, nota: 400)]).single.hecho, isTrue);

      final pendiente = con([
        ev(1, 'Seguimiento', dia: 20),
        ev(2, 'Q1', padreId: 1, nota: 300),
        ev(3, 'Q2', padreId: 1),
      ]);
      expect(pendiente.single.hecho, isFalse);
      final completa = con([
        ev(1, 'Seguimiento', dia: 20),
        ev(2, 'Q1', padreId: 1, nota: 300),
        ev(3, 'Q2', padreId: 1, nota: 450),
      ]);
      expect(completa.single.hecho, isTrue);
    });

    test('pasada sin nota va en "falta registrar la nota", no en atrasadas',
        () {
      final items = itemsAgenda(
        [tarea('Taller viejo', 1)],
        materias,
        evaluaciones: [
          ev(1, 'Parcial pasado', dia: 1),
          ev(2, 'Parcial calificado', dia: 1, nota: 380),
          ev(3, 'Parcial próximo', dia: 9),
        ],
      );
      final lista = agruparLista(items, hoy);
      expect(titulos(lista.atrasadas), ['Taller viejo']);
      expect(titulos(lista.sinNota), ['Parcial pasado']);
      expect(titulos(lista.hechas), ['Parcial calificado']);
      expect(titulos(lista.proximas.single.items), ['Parcial próximo']);
    });

    test('una evaluación sin nota no pone borde rojo en el calendario', () {
      final dia = itemsAgenda(const [], materias,
          evaluaciones: [ev(1, 'Parcial pasado', dia: 1)]);
      expect(marcasDelDia(dia, hoy).atrasado, isFalse);
      expect(faltaNota(dia.single, hoy), isTrue);
      expect(estaAtrasado(dia.single, hoy), isFalse);
    });

    test('detalle con porcentaje solo en primer nivel', () {
      final items = itemsAgenda(const [], materias, evaluaciones: [
        ev(1, 'Parcial', dia: 10, hora: 480),
        ev(2, 'Seguimiento'),
        ev(3, 'Quiz', padreId: 2, dia: 11, porcentaje: 5000),
      ]);
      expect(detalleItem(items[0]), 'Evaluación · Cálculo · 30 % · 8:00');
      expect(detalleItem(items[1]), 'Evaluación · Cálculo');
    });
  });

  group('Hoy: próximos 7 días', () {
    final items = itemsAgenda([
      tarea('Ayer', 1),
      tarea('Hoy temprano', 2, hora: 420), // la hora ya pasó: sigue
      tarea('Hoy hecha', 2, hecha: true),
      tarea('Domingo', 8), // hoy + 6: entra
      tarea('Lunes siguiente', 9), // hoy + 7: no entra
      tarea('Mañana', 3, materiaId: 3), // materia cancelada
    ], materias, evaluaciones: [
      Evaluacion(
          id: 1,
          materiaId: 2,
          nombre: 'Parcial',
          porcentaje: 3000,
          fecha: DateTime(2026, 11, 4)),
    ]);

    test('de hoy a hoy + 6, solo pendientes, en orden', () {
      expect(titulos(proximosDias(items, hoy)),
          ['Hoy temprano', 'Parcial', 'Domingo']);
    });

    test('otro número de días', () {
      expect(titulos(proximosDias(items, hoy, dias: 1)), ['Hoy temprano']);
      expect(titulos(proximosDias(items, hoy, dias: 8)),
          ['Hoy temprano', 'Parcial', 'Domingo', 'Lunes siguiente']);
    });

    test('a medianoche la ventana se corre', () {
      final martes = DateTime(2026, 11, 3, 0, 0);
      expect(titulos(proximosDias(items, martes)),
          ['Parcial', 'Domingo', 'Lunes siguiente']);
    });

    test('etiquetaCorta', () {
      expect(etiquetaCorta(DateTime(2026, 11, 2), hoy), 'Hoy');
      expect(etiquetaCorta(DateTime(2026, 11, 3), hoy), 'Mañana');
      expect(etiquetaCorta(DateTime(2026, 11, 1), hoy), 'Ayer');
      expect(etiquetaCorta(DateTime(2026, 11, 5), hoy), 'Jueves');
      expect(etiquetaCorta(DateTime(2026, 11, 8), hoy), 'Domingo');
      expect(etiquetaCorta(DateTime(2026, 11, 9), hoy), '9 nov 2026');
      expect(etiquetaCorta(DateTime(2026, 10, 20), hoy), '20 oct 2026');
    });

    test('textos del resumen', () {
      expect(textoAtrasadas(1), '1 tarea atrasada');
      expect(textoAtrasadas(3), '3 tareas atrasadas');
      expect(textoSinNota(1), '1 evaluación sin nota registrada');
      expect(textoSinNota(2), '2 evaluaciones sin nota registrada');
    });
  });
}
