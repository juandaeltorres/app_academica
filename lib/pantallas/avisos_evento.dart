import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/avisos.dart';
import '../dominio/recordatorio.dart';
import '../estado/providers.dart';
import 'recordatorio_dialogo.dart';

/// Ámbar de advertencia (D-012).
const _ambar = Color(0xFF8A5A00);

/// Sección "Avisos" de los formularios de tarea y de evaluación (D-026).
/// No guarda nada: trabaja sobre un borrador ([modo] y [propios]) que el
/// formulario guarda con su botón "Guardar".
class SeccionAvisos extends ConsumerWidget {
  const SeccionAvisos({
    super.key,
    required this.modo,
    required this.propios,
    required this.hora,
    required this.onModo,
    required this.onPropios,
    this.motivoDesactivada,
  });

  final ModoAvisos modo;
  final List<Recordatorio> propios;

  /// La hora del evento (para advertir qué avisos no sonarán).
  final int? hora;
  final ValueChanged<ModoAvisos> onModo;
  final ValueChanged<List<Recordatorio>> onPropios;

  /// Si no es null, la sección se ve desactivada con este texto (por
  /// ejemplo, una evaluación sin fecha).
  final String? motivoDesactivada;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final globales = switch (ref.watch(recordatoriosGlobalesProvider)) {
      AsyncData(:final value) => value,
      _ => const <Recordatorio>[],
    };
    final activa = motivoDesactivada == null;

    void elegir(ModoAvisos nuevo) {
      // La primera vez que pasa a "Propios", empieza con los globales.
      if (nuevo == ModoAvisos.propios && propios.isEmpty) {
        onPropios(propiosIniciales(const [], globales));
      }
      onModo(nuevo);
    }

    Future<void> editar(int? indice) async {
      final nuevo = await editarRecordatorio(
        context,
        existente: indice == null ? null : propios[indice],
      );
      if (nuevo == null) return;
      final lista = List.of(propios);
      if (indice == null) {
        lista.add(nuevo);
      } else {
        lista[indice] = nuevo;
      }
      onPropios(lista);
    }

    final efectivos =
        recordatoriosEfectivos(modo, globales: globales, propios: propios);
    final noSaldran = activa ? avisosQueNoSaldran(efectivos, hora) : const [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Avisos', style: tema.textTheme.labelLarge),
        const SizedBox(height: 8),
        SegmentedButton<ModoAvisos>(
          segments: const [
            ButtonSegment(value: ModoAvisos.global, label: Text('Global')),
            ButtonSegment(value: ModoAvisos.propios, label: Text('Propios')),
            ButtonSegment(value: ModoAvisos.ninguno, label: Text('Sin avisos')),
          ],
          selected: {modo},
          showSelectedIcon: false,
          onSelectionChanged: activa ? (s) => elegir(s.first) : null,
        ),
        const SizedBox(height: 8),
        if (!activa)
          Text(motivoDesactivada!, style: tema.textTheme.bodySmall)
        else
          switch (modo) {
            ModoAvisos.global => _Global(globales),
            ModoAvisos.propios => _Propios(
                propios: propios,
                onEditar: editar,
                onQuitar: (i) => onPropios(List.of(propios)..removeAt(i)),
              ),
            ModoAvisos.ninguno => Text('Este evento no tendrá avisos.',
                style: tema.textTheme.bodyMedium),
          },
        for (final r in noSaldran)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                const Icon(Icons.warning_amber_rounded,
                    size: 18, color: _ambar),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '"${r.descripcion}" no sonará porque no tiene hora.',
                    style: const TextStyle(color: _ambar),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Los globales, solo para leer.
class _Global extends StatelessWidget {
  const _Global(this.globales);

  final List<Recordatorio> globales;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final gris = tema.colorScheme.onSurfaceVariant;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (globales.isEmpty)
          Text('No hay recordatorios globales: no saldrán avisos.',
              style: TextStyle(color: gris))
        else
          for (final r in globales)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  Icon(Icons.notifications_outlined, size: 18, color: gris),
                  const SizedBox(width: 8),
                  Text(r.descripcion, style: TextStyle(color: gris)),
                ],
              ),
            ),
        const SizedBox(height: 4),
        Text('Se cambian en Configuración.', style: tema.textTheme.bodySmall),
      ],
    );
  }
}

/// La lista editable de los propios (máximo [maxRecordatorios]).
class _Propios extends StatelessWidget {
  const _Propios({
    required this.propios,
    required this.onEditar,
    required this.onQuitar,
  });

  final List<Recordatorio> propios;

  /// null = agregar uno nuevo.
  final void Function(int? indice) onEditar;
  final void Function(int indice) onQuitar;

  @override
  Widget build(BuildContext context) {
    final puede = puedeAgregarRecordatorio(propios.length);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (propios.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 4),
            child: Text('Sin recordatorios: este evento no tendrá avisos.'),
          )
        else
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                for (final (i, r) in propios.indexed)
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.notifications_outlined),
                    title: Text(r.descripcion),
                    onTap: () => onEditar(i),
                    trailing: IconButton(
                      tooltip: 'Quitar',
                      icon: const Icon(Icons.close),
                      onPressed: () => onQuitar(i),
                    ),
                  ),
              ],
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: puede ? () => onEditar(null) : null,
            icon: const Icon(Icons.add),
            label: Text(
                puede ? 'Recordatorio' : 'Máximo $maxRecordatorios recordatorios'),
          ),
        ),
      ],
    );
  }
}
