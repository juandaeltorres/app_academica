import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../dominio/agenda.dart';
import '../estado/agenda_provider.dart';
import 'agenda_page.dart';
import 'tarea_form_page.dart';

/// Vista de calendario de la Agenda: el calendario (mes, dos semanas o
/// semana) y, debajo, lo del día elegido.
class AgendaCalendario extends ConsumerStatefulWidget {
  const AgendaCalendario({super.key, required this.items});

  final List<ItemAgenda> items;

  @override
  ConsumerState<AgendaCalendario> createState() => _AgendaCalendarioState();
}

class _AgendaCalendarioState extends ConsumerState<AgendaCalendario> {
  /// Día que define qué mes (o semana) se ve. Cambia al deslizar; es
  /// distinto del día elegido.
  late DateTime _foco = ref.read(diaAgendaProvider);

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final cs = tema.colorScheme;
    final dia = ref.watch(diaAgendaProvider);
    final formato = ref.watch(formatoAgendaProvider);
    final hoy = DateTime.now();

    // Si se elige otro día desde fuera (botón "Hoy"), el calendario va ahí.
    ref.listen(diaAgendaProvider, (_, nuevo) => setState(() => _foco = nuevo));

    final porDia = indexarPorDia(widget.items);
    List<ItemAgenda> delDia(DateTime d) => porDia[claveDia(d)] ?? const [];
    final itemsDia = delDia(dia);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          margin: const EdgeInsets.only(top: 4),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: TableCalendar<ItemAgenda>(
              locale: 'es',
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2035, 12, 31),
              focusedDay: _foco,
              currentDay: hoy,
              startingDayOfWeek: StartingDayOfWeek.monday,
              calendarFormat: formato,
              availableCalendarFormats: const {
                CalendarFormat.month: 'Mes',
                CalendarFormat.twoWeeks: '2 semanas',
                CalendarFormat.week: 'Semana',
              },
              // El deslizamiento vertical lo usa la lista que lo contiene.
              availableGestures: AvailableGestures.horizontalSwipe,
              selectedDayPredicate: (d) => mismoDia(d, dia),
              eventLoader: delDia,
              onDaySelected: (elegido, foco) {
                _foco = foco;
                ref.read(diaAgendaProvider.notifier).elegir(elegido);
              },
              onDayLongPressed: (d, _) =>
                  abrirFormularioTarea(context, fechaInicial: d),
              onPageChanged: (foco) => _foco = foco,
              onFormatChanged: (f) =>
                  ref.read(formatoAgendaProvider.notifier).elegir(f),
              headerStyle: HeaderStyle(
                titleCentered: true,
                formatButtonShowsNext: false,
                titleTextFormatter: (fecha, locale) {
                  final t = DateFormat.yMMMM(locale).format(fecha);
                  return '${t[0].toUpperCase()}${t.substring(1)}';
                },
                formatButtonDecoration: BoxDecoration(
                  border: Border.all(color: cs.outline),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: tema.textTheme.labelMedium!,
                weekendStyle: tema.textTheme.labelMedium!
                    .copyWith(color: cs.onSurfaceVariant),
              ),
              calendarStyle: CalendarStyle(
                outsideDaysVisible: true,
                todayDecoration: BoxDecoration(
                  color: cs.primaryContainer,
                  shape: BoxShape.circle,
                ),
                todayTextStyle: TextStyle(color: cs.onPrimaryContainer),
                selectedDecoration: BoxDecoration(
                  color: cs.primary,
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: TextStyle(color: cs.onPrimary),
                defaultTextStyle: TextStyle(color: cs.onSurface),
                weekendTextStyle: TextStyle(color: cs.onSurface),
              ),
              calendarBuilders: CalendarBuilders<ItemAgenda>(
                // Días con pendientes atrasadas: borde rojo.
                defaultBuilder: (context, d, _) {
                  if (!marcasDelDia(delDia(d), hoy).atrasado) return null;
                  return Container(
                    margin: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: colorAtrasado, width: 1.5),
                    ),
                    alignment: Alignment.center,
                    child: Text('${d.day}',
                        style: const TextStyle(color: colorAtrasado)),
                  );
                },
                markerBuilder: (context, d, eventos) {
                  if (eventos.isEmpty) return null;
                  return Positioned(
                    bottom: 4,
                    child: _Puntos(marcasDelDia(eventos, hoy)),
                  );
                },
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 4),
          child: Text(
            etiquetaDia(dia, hoy),
            style: tema.textTheme.titleMedium,
          ),
        ),
        if (itemsDia.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              'Nada para este día.\n'
              'Mantén presionado un día para agregarle una tarea.',
              textAlign: TextAlign.center,
              style: tema.textTheme.bodySmall,
            ),
          ),
        for (final i in itemsDia)
          ItemAgendaTile(
            item: i,
            atrasado: estaAtrasado(i, hoy),
            sinNota: faltaNota(i, hoy),
          ),
      ],
    );
  }
}

/// Los puntos de una casilla: uno por ítem (máximo 3) y "+" si hay más.
class _Puntos extends StatelessWidget {
  const _Puntos(this.marcas);

  final MarcasDia marcas;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Opacity(
      opacity: marcas.todoHecho ? 0.35 : 1,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final c in marcas.colores)
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 1),
              decoration: BoxDecoration(
                color: c == null ? cs.primary : Color(c),
                shape: BoxShape.circle,
              ),
            ),
          if (marcas.extra > 0)
            Text(
              '+',
              style: TextStyle(
                fontSize: 10,
                height: 0.6,
                color: cs.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}
