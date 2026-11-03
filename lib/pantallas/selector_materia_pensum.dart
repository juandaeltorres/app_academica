import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/historial.dart';
import '../dominio/materia.dart';
import '../dominio/pensum.dart';
import '../estado/providers.dart';

/// Lo que se eligió en el selector: una materia del pensum, o null para
/// "Fuera del pensum".
typedef EleccionPensum = ({MateriaPensum? materia});

/// Las materias del pensum activo (vacío si no hay pensum o aún carga).
List<MateriaPensum> materiasDelPensum(WidgetRef ref) {
  final pensum = switch (ref.watch(pensumActivoProvider)) {
    AsyncData(:final value) => value,
    _ => null,
  };
  if (pensum == null) return const [];
  return switch (ref.watch(materiasPensumProvider(pensum.id!))) {
    AsyncData(:final value) => value,
    _ => const [],
  };
}

/// Ids de las materias del pensum que ya están aprobadas.
Set<int> pensumAprobadas(WidgetRef ref) {
  final materias = switch (ref.watch(todasLasMateriasProvider)) {
    AsyncData(:final value) => value,
    _ => const <Materia>[],
  };
  return {
    for (final m in materias)
      if (m.estado == EstadoMateria.aprobada && m.materiaPensumId != null)
        m.materiaPensumId!,
  };
}

/// Abre la hoja con buscador. Devuelve null si se cierra sin elegir.
Future<EleccionPensum?> elegirMateriaPensum(
  BuildContext context, {
  required List<MateriaPensum> materias,
  required Set<int> aprobadas,
  int? actual,
}) {
  return showModalBottomSheet<EleccionPensum>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (context, scroll) => _Selector(
        materias: materias,
        aprobadas: aprobadas,
        actual: actual,
        scroll: scroll,
      ),
    ),
  );
}

class _Selector extends StatefulWidget {
  const _Selector({
    required this.materias,
    required this.aprobadas,
    required this.actual,
    required this.scroll,
  });

  final List<MateriaPensum> materias;
  final Set<int> aprobadas;
  final int? actual;
  final ScrollController scroll;

  @override
  State<_Selector> createState() => _SelectorState();
}

class _SelectorState extends State<_Selector> {
  String _filtro = '';

  bool _coincide(MateriaPensum m) {
    final f = normalizarNombre(_filtro);
    if (f.isEmpty) return true;
    return normalizarNombre(m.nombre).contains(f) ||
        (m.codigo ?? '').toLowerCase().contains(_filtro.trim().toLowerCase());
  }

  String _grupo(MateriaPensum m) =>
      m.nivel == null ? 'Propedéuticas' : 'Nivel ${m.nivel}';

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    const verde = Color(0xFF17663A);
    final visibles = [
      for (final m in widget.materias)
        if (_coincide(m)) m,
    ];
    final filas = <Widget>[];
    String? grupoAnterior;
    for (final m in visibles) {
      final grupo = _grupo(m);
      if (grupo != grupoAnterior) {
        filas.add(Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            grupo.toUpperCase(),
            style: tema.textTheme.labelMedium?.copyWith(
              color: tema.colorScheme.primary,
              letterSpacing: 1.2,
            ),
          ),
        ));
        grupoAnterior = grupo;
      }
      final aprobada = widget.aprobadas.contains(m.id);
      filas.add(ListTile(
        selected: m.id == widget.actual,
        title: Text(m.nombre),
        subtitle: Text([
          if (m.codigo != null) m.codigo!,
          '${m.creditos} créditos',
          if (aprobada) 'Aprobada',
        ].join(' · ')),
        trailing: m.id == widget.actual
            ? const Icon(Icons.check)
            : aprobada
                ? const Icon(Icons.check_circle_outline, color: verde)
                : null,
        onTap: () => Navigator.of(context).pop((materia: m)),
      ));
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: TextField(
            onChanged: (v) => setState(() => _filtro = v),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Buscar por nombre o código',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            controller: widget.scroll,
            children: [
              ListTile(
                selected: widget.actual == null,
                leading: const Icon(Icons.link_off),
                title: const Text('Fuera del pensum'),
                subtitle: const Text('Ej. una electiva libre o un curso extra'),
                trailing:
                    widget.actual == null ? const Icon(Icons.check) : null,
                onTap: () => Navigator.of(context).pop((materia: null)),
              ),
              if (widget.materias.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No hay pensum cargado.'),
                )
              else if (visibles.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Ninguna materia coincide.'),
                ),
              ...filas,
            ],
          ),
        ),
      ],
    );
  }
}

/// Campo de formulario que muestra la materia del pensum elegida (o "Fuera
/// del pensum") y abre el selector al tocarlo.
class CampoMateriaPensum extends StatelessWidget {
  const CampoMateriaPensum({
    super.key,
    required this.elegida,
    required this.onTap,
    this.ayuda,
  });

  final MateriaPensum? elegida;
  final VoidCallback onTap;
  final String? ayuda;

  @override
  Widget build(BuildContext context) {
    final m = elegida;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Materia del pensum',
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.arrow_drop_down),
          helperText: ayuda,
          helperMaxLines: 3,
        ),
        child: Text(m == null
            ? 'Fuera del pensum'
            : [
                m.nombre,
                if (m.codigo != null) m.codigo!,
                '${m.creditos} cr.',
              ].join(' · ')),
      ),
    );
  }
}
