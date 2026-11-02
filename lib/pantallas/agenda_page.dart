import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/agenda.dart';
import '../dominio/tarea_evento.dart';
import '../estado/agenda_provider.dart';
import '../estado/providers.dart';
import 'agenda_calendario.dart';
import 'notas_page.dart';
import 'tarea_form_page.dart';
import 'widgets_materia.dart';

/// Rojo de "atrasada" (el mismo de "reprobada", D-012).
const colorAtrasado = Color(0xFF8C1D18);

/// Ámbar de "falta registrar la nota" (el de "en riesgo", D-012).
const colorSinNota = Color(0xFF8A5A00);

/// Pestaña Agenda: lista de pendientes o calendario.
class AgendaPage extends ConsumerWidget {
  const AgendaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final vista = ref.watch(vistaAgendaProvider);
    final dia = ref.watch(diaAgendaProvider);

    final contenido = switch (ref.watch(agendaProvider)) {
      AsyncData(:final value) => vista == VistaAgenda.lista
          ? _lista(context, value)
          : [AgendaCalendario(items: value)],
      AsyncError(:final error) => [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text('No se pudo cargar la agenda: $error'),
          ),
        ],
      _ => const [
          Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
    };

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => abrirFormularioTarea(
          context,
          fechaInicial: vista == VistaAgenda.calendario ? dia : null,
        ),
        icon: const Icon(Icons.add),
        label: const Text('Tarea'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Agenda', style: tema.textTheme.headlineSmall),
              ),
              if (vista == VistaAgenda.calendario)
                TextButton.icon(
                  onPressed: () => ref.read(diaAgendaProvider.notifier).hoy(),
                  icon: const Icon(Icons.today),
                  label: const Text('Hoy'),
                ),
            ],
          ),
          const SizedBox(height: 12),
          SegmentedButton<VistaAgenda>(
            segments: const [
              ButtonSegment(
                value: VistaAgenda.lista,
                icon: Icon(Icons.view_agenda_outlined),
                label: Text('Lista'),
              ),
              ButtonSegment(
                value: VistaAgenda.calendario,
                icon: Icon(Icons.calendar_month_outlined),
                label: Text('Calendario'),
              ),
            ],
            selected: {vista},
            onSelectionChanged: (s) =>
                ref.read(vistaAgendaProvider.notifier).elegir(s.first),
          ),
          const SizedBox(height: 8),
          ...contenido,
        ],
      ),
    );
  }

  List<Widget> _lista(BuildContext context, List<ItemAgenda> items) {
    final tema = Theme.of(context);
    final hoy = DateTime.now();
    final lista = agruparLista(items, hoy);

    if (items.isEmpty) {
      return const [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 32),
          child: Text(
            'No tienes tareas ni evaluaciones con fecha.\n'
            'Toca "+ Tarea" para agregar la primera.',
            textAlign: TextAlign.center,
          ),
        ),
      ];
    }

    Widget titulo(String texto, {Color? color, IconData? icono}) => Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 4),
          child: Row(
            children: [
              if (icono != null) ...[
                Icon(icono, size: 20, color: color),
                const SizedBox(width: 6),
              ],
              Expanded(
                child: Text(
                  texto,
                  style: tema.textTheme.titleMedium?.copyWith(color: color),
                ),
              ),
            ],
          ),
        );

    return [
      if (lista.atrasadas.isNotEmpty) ...[
        titulo('Atrasadas',
            color: colorAtrasado, icono: Icons.warning_amber_rounded),
        for (final i in lista.atrasadas)
          ItemAgendaTile(item: i, mostrarFecha: true, atrasado: true),
      ],
      if (lista.sinNota.isNotEmpty) ...[
        titulo('Falta registrar la nota',
            color: colorSinNota, icono: Icons.pending_actions),
        for (final i in lista.sinNota)
          ItemAgendaTile(item: i, mostrarFecha: true, sinNota: true),
      ],
      if (lista.proximas.isEmpty &&
          lista.atrasadas.isEmpty &&
          lista.sinNota.isEmpty)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: Text('No tienes pendientes.', textAlign: TextAlign.center),
        ),
      for (final g in lista.proximas) ...[
        titulo(
          etiquetaDia(g.dia, hoy),
          color: mismoDia(g.dia, hoy) ? tema.colorScheme.primary : null,
        ),
        for (final i in g.items) ItemAgendaTile(item: i),
      ],
      if (lista.hechas.isNotEmpty) ...[
        const SizedBox(height: 8),
        Card(
          child: ExpansionTile(
            shape: const Border(),
            leading: const Icon(Icons.check_circle_outline),
            title: Text('Hechas (${lista.hechas.length})'),
            children: [
              for (final i in lista.hechas)
                ItemAgendaTile(item: i, mostrarFecha: true, plano: true),
            ],
          ),
        ),
      ],
    ];
  }
}

/// Una fila de la Agenda: color de la materia, casilla de hecho (tareas) o
/// ícono de Notas (evaluaciones), título y detalle. Tocar una tarea abre su
/// formulario; tocar una evaluación abre Notas con su materia desplegada.
class ItemAgendaTile extends ConsumerWidget {
  const ItemAgendaTile({
    super.key,
    required this.item,
    this.mostrarFecha = false,
    this.fechaCorta = false,
    this.atrasado = false,
    this.sinNota = false,
    this.plano = false,
  });

  final ItemAgenda item;

  /// Antepone la fecha al detalle (en atrasadas y hechas).
  final bool mostrarFecha;

  /// Antepone "Hoy", "Mañana" o el día de la semana (en Hoy).
  final bool fechaCorta;
  final bool atrasado;
  final bool sinNota;

  /// Sin tarjeta (dentro de la sección de hechas).
  final bool plano;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final color = item.materia?.color ?? tema.colorScheme.primary.toARGB32();
    final detalle = [
      if (mostrarFecha)
        etiquetaDia(item.fecha, DateTime.now())
      else if (fechaCorta)
        etiquetaCorta(item.fecha, DateTime.now()),
      detalleItem(item),
    ].where((t) => t.isNotEmpty).join(' · ');

    final Widget casilla;
    final VoidCallback onTap;
    Widget? derecha;
    switch (item) {
      case ItemTarea(:final tarea):
        casilla = Checkbox(
          value: tarea.hecha,
          onChanged: (v) => ref.read(baseDatosProvider).marcarTarea(
                tarea.id!,
                v == true ? EstadoTarea.hecha : EstadoTarea.pendiente,
              ),
        );
        onTap = () => abrirFormularioTarea(context, existente: tarea);
      case ItemEvaluacion(:final evaluacion, :final materia):
        casilla = SizedBox(
          width: 48,
          child: Tooltip(
            message: 'Evaluación: la nota se registra en Notas',
            child: Icon(Icons.grading, color: tema.colorScheme.primary),
          ),
        );
        onTap = () => abrirNotasDe(context, ref, materia);
        final nota = evaluacion.nota;
        if (nota != null) {
          derecha = Text(
            escalaActual(ref).formatear(nota),
            style: tema.textTheme.titleMedium,
          );
        }
    }

    final tile = ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.only(left: 12, right: 8),
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [BarraColor(color, alto: 32), casilla],
      ),
      title: Text(
        item.titulo,
        style: item.hecho
            ? TextStyle(
                decoration: TextDecoration.lineThrough,
                color: tema.colorScheme.onSurfaceVariant,
              )
            : null,
      ),
      subtitle: Text(
        detalle,
        style: atrasado
            ? const TextStyle(color: colorAtrasado)
            : sinNota
                ? const TextStyle(color: colorSinNota)
                : null,
      ),
      trailing: derecha,
    );
    return plano ? tile : Card(child: tile);
  }
}
