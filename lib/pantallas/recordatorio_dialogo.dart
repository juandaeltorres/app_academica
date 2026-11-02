import 'package:flutter/material.dart';

import '../dominio/avisos.dart';
import '../dominio/bloque_horario.dart';
import '../dominio/recordatorio.dart';

/// Abre el diálogo para crear ([existente] null) o editar un recordatorio.
/// Devuelve el recordatorio armado (conservando id y dueño) o null si se
/// cancela. No guarda nada: eso lo hace quien lo llama.
Future<Recordatorio?> editarRecordatorio(
  BuildContext context, {
  Recordatorio? existente,
}) {
  return showDialog<Recordatorio>(
    context: context,
    builder: (_) => _RecordatorioDialogo(existente: existente),
  );
}

class _RecordatorioDialogo extends StatefulWidget {
  const _RecordatorioDialogo({this.existente});

  final Recordatorio? existente;

  @override
  State<_RecordatorioDialogo> createState() => _RecordatorioDialogoState();
}

class _RecordatorioDialogoState extends State<_RecordatorioDialogo> {
  late ClaseRecordatorio _clase;
  late final TextEditingController _valorAntes;
  late UnidadAntes _unidad;
  late final TextEditingController _dias;
  late int _hora;

  @override
  void initState() {
    super.initState();
    final e = widget.existente;
    _clase = e?.clase ?? ClaseRecordatorio.antesDeLaHora;
    final (valor, unidad) = e?.clase == ClaseRecordatorio.antesDeLaHora
        ? descomponerMinutos(e!.cantidad)
        : (1, UnidadAntes.horas);
    _valorAntes = TextEditingController(text: '$valor');
    _unidad = unidad;
    _dias = TextEditingController(
      text: e?.clase == ClaseRecordatorio.diasAntesALaHora
          ? '${e!.cantidad}'
          : '1',
    );
    _hora = e?.hora ?? 19 * 60;
  }

  @override
  void dispose() {
    _valorAntes.dispose();
    _dias.dispose();
    super.dispose();
  }

  /// El recordatorio tal como está escrito; null si un número no se lee.
  Recordatorio? get _modelo {
    final e = widget.existente;
    switch (_clase) {
      case ClaseRecordatorio.antesDeLaHora:
        final v = int.tryParse(_valorAntes.text.trim());
        if (v == null) return null;
        return Recordatorio(
          id: e?.id,
          tareaId: e?.tareaId,
          evaluacionId: e?.evaluacionId,
          clase: _clase,
          cantidad: v * _unidad.factor,
        );
      case ClaseRecordatorio.diasAntesALaHora:
        final d = int.tryParse(_dias.text.trim());
        if (d == null) return null;
        return Recordatorio(
          id: e?.id,
          tareaId: e?.tareaId,
          evaluacionId: e?.evaluacionId,
          clase: _clase,
          cantidad: d,
          hora: _hora,
        );
    }
  }

  Future<void> _elegirHora() async {
    final elegida = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _hora ~/ 60, minute: _hora % 60),
    );
    if (elegida != null) {
      setState(() => _hora = elegida.hour * 60 + elegida.minute);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final modelo = _modelo;
    final errores = modelo?.validar() ?? const <ErrorRecordatorio>{};
    final valido = modelo != null && errores.isEmpty;
    void alCambiar(String _) => setState(() {});

    return AlertDialog(
      title: Text(widget.existente == null
          ? 'Nuevo recordatorio'
          : 'Editar recordatorio'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<ClaseRecordatorio>(
              segments: const [
                ButtonSegment(
                  value: ClaseRecordatorio.antesDeLaHora,
                  label: Text('Antes de la hora'),
                ),
                ButtonSegment(
                  value: ClaseRecordatorio.diasAntesALaHora,
                  label: Text('Días antes'),
                ),
              ],
              selected: {_clase},
              showSelectedIcon: false,
              onSelectionChanged: (s) => setState(() => _clase = s.first),
            ),
            const SizedBox(height: 16),
            if (_clase == ClaseRecordatorio.antesDeLaHora) ...[
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _valorAntes,
                      onChanged: alCambiar,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Cuánto',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  DropdownButton<UnidadAntes>(
                    value: _unidad,
                    items: [
                      for (final u in UnidadAntes.values)
                        DropdownMenuItem(value: u, child: Text(u.etiqueta)),
                    ],
                    onChanged: (u) =>
                        setState(() => _unidad = u ?? _unidad),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Solo sale si el evento tiene hora.',
                style: tema.textTheme.bodySmall,
              ),
            ] else ...[
              TextField(
                controller: _dias,
                onChanged: alCambiar,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Días antes',
                  helperText: '0 = el mismo día',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.schedule),
                title: const Text('A las'),
                subtitle: Text(formatearHora(_hora)),
                onTap: _elegirHora,
              ),
              Text(
                'Sale aunque el evento no tenga hora.',
                style: tema.textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 12),
            if (modelo == null)
              Text('Escribe un número entero.',
                  style: TextStyle(color: tema.colorScheme.error))
            else if (errores.isNotEmpty)
              for (final e in errores)
                Text(e.mensaje,
                    style: TextStyle(color: tema.colorScheme.error))
            else
              Text('Aviso: ${modelo.descripcion}',
                  style: tema.textTheme.titleSmall),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido ? () => Navigator.pop(context, modelo) : null,
          child: const Text('Listo'),
        ),
      ],
    );
  }
}
