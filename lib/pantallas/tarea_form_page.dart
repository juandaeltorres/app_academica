import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/bloque_horario.dart';
import '../dominio/formato_fecha.dart';
import '../dominio/materia.dart';
import '../dominio/recordatorio.dart';
import '../dominio/semestre.dart';
import '../dominio/tarea_evento.dart';
import '../estado/providers.dart';
import 'avisos_evento.dart';
import 'widgets_materia.dart';

/// En el selector de materia, "Sin materia" (los ids reales empiezan en 1).
const _sinMateria = 0;

/// Abre el formulario para crear o editar una tarea.
void abrirFormularioTarea(
  BuildContext context, {
  TareaEvento? existente,
  DateTime? fechaInicial,
}) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) =>
          TareaFormPage(existente: existente, fechaInicial: fechaInicial),
    ),
  );
}

/// Crear o editar una tarea, entrega, quiz u otro evento.
class TareaFormPage extends ConsumerStatefulWidget {
  const TareaFormPage({super.key, this.existente, this.fechaInicial});

  final TareaEvento? existente;
  final DateTime? fechaInicial;

  @override
  ConsumerState<TareaFormPage> createState() => _TareaFormPageState();
}

class _TareaFormPageState extends ConsumerState<TareaFormPage> {
  late final TextEditingController _titulo;
  late final TextEditingController _descripcion;
  late TipoTarea _tipo;
  late int _materiaId;
  late DateTime _fecha;
  int? _hora;
  late EstadoTarea _estado;
  late ModoAvisos _avisos;

  /// Borrador de los recordatorios propios (se guardan con "Guardar").
  List<Recordatorio> _propios = const [];

  /// Al editar, se leen los propios guardados antes de dejar guardar, para
  /// no borrarlos sin querer.
  bool _cargandoPropios = false;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existente;
    _titulo = TextEditingController(text: e?.titulo ?? '');
    _descripcion = TextEditingController(text: e?.descripcion ?? '');
    _tipo = e?.tipo ?? TipoTarea.tarea;
    _materiaId = e?.materiaId ?? _sinMateria;
    _fecha = soloDia(e?.fecha ?? widget.fechaInicial ?? DateTime.now());
    _hora = e?.hora;
    _estado = e?.estado ?? EstadoTarea.pendiente;
    _avisos = e?.avisos ?? ModoAvisos.global;
    final id = e?.id;
    if (id != null) {
      _cargandoPropios = true;
      ref
          .read(baseDatosProvider)
          .observarRecordatoriosDeTarea(id)
          .first
          .then((lista) {
        if (!mounted) return;
        setState(() {
          _propios = lista;
          _cargandoPropios = false;
        });
      });
    }
  }

  @override
  void dispose() {
    _titulo.dispose();
    _descripcion.dispose();
    super.dispose();
  }

  TareaEvento _modelo(int materiaId) {
    final e = widget.existente;
    return TareaEvento(
      id: e?.id,
      materiaId: materiaId == _sinMateria ? null : materiaId,
      titulo: _titulo.text,
      descripcion: _descripcion.text,
      fecha: _fecha,
      hora: _hora,
      tipo: _tipo,
      estado: _estado,
      avisos: _avisos,
    );
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035, 12, 31),
    );
    if (elegida != null) setState(() => _fecha = soloDia(elegida));
  }

  Future<void> _elegirHora() async {
    final h = _hora ?? 7 * 60;
    final elegida = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: h ~/ 60, minute: h % 60),
    );
    if (elegida != null) {
      setState(() => _hora = elegida.hour * 60 + elegida.minute);
    }
  }

  Future<void> _guardar(TareaEvento tarea) async {
    setState(() => _guardando = true);
    final db = ref.read(baseDatosProvider);
    try {
      // La tarea primero (si es nueva, ahí nace su id) y después sus
      // avisos; en una transacción: todo o nada.
      await db.transaction(() async {
        final id = await db.guardarTarea(tarea);
        await db.guardarAvisosDe(_avisos, _propios, tareaId: id);
      });
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      setState(() => _guardando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo guardar: $e')),
      );
    }
  }

  Future<void> _eliminar(TareaEvento tarea) async {
    final db = ref.read(baseDatosProvider);
    final navegador = Navigator.of(context);
    final ok = await confirmar(
      context,
      titulo: '¿Eliminar "${tarea.titulo}"?',
      mensaje: 'No se puede deshacer.',
      accion: 'Eliminar',
    );
    if (!ok) return;
    navegador.pop();
    await db.eliminarTarea(tarea.id!);
  }

  /// Materias que se pueden elegir: las en curso del semestre activo (o de
  /// todos, si no hay activo). Si la tarea ya tenía otra, se conserva.
  List<Materia> _opciones(List<Materia> todas, List<Semestre> semestres) {
    final activo = semestres.where((s) => s.activo).firstOrNull;
    final opciones = todas
        .where((m) =>
            m.estado == EstadoMateria.enCurso &&
            (activo == null || m.semestreId == activo.id))
        .toList()
      ..sort((a, b) => a.nombre.compareTo(b.nombre));
    final actual = widget.existente?.materiaId;
    if (actual != null && !opciones.any((m) => m.id == actual)) {
      final m = todas.where((m) => m.id == actual).firstOrNull;
      if (m != null) opciones.add(m);
    }
    return opciones;
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final todas = switch (ref.watch(todasLasMateriasProvider)) {
      AsyncData(:final value) => value,
      _ => const <Materia>[],
    };
    final semestres = switch (ref.watch(semestresProvider)) {
      AsyncData(:final value) => value,
      _ => const <Semestre>[],
    };
    final opciones = _opciones(todas, semestres);
    // Si la materia elegida ya no está entre las opciones, queda "Sin materia".
    final materiaId = opciones.any((m) => m.id == _materiaId)
        ? _materiaId
        : _sinMateria;

    final existente = widget.existente;
    final modelo = _modelo(materiaId);
    final errores = modelo.validar();
    final hora = _hora;

    return Scaffold(
      appBar: AppBar(
        title: Text(existente == null ? 'Nueva tarea' : 'Editar tarea'),
        actions: [
          if (existente != null)
            IconButton(
              tooltip: 'Eliminar',
              onPressed: () => _eliminar(existente),
              icon: const Icon(Icons.delete_outline),
            ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed:
                  errores.isEmpty && !_guardando && !_cargandoPropios
                      ? () => _guardar(modelo)
                      : null,
              child: const Text('Guardar'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              controller: _titulo,
              autofocus: existente == null,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            Text('Tipo', style: tema.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final t in TipoTarea.values)
                  ChoiceChip(
                    label: Text(t.etiqueta),
                    selected: _tipo == t,
                    onSelected: (_) => setState(() => _tipo = t),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Materia',
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: materiaId,
                  isExpanded: true,
                  items: [
                    const DropdownMenuItem(
                      value: _sinMateria,
                      child: Text('Sin materia'),
                    ),
                    for (final m in opciones)
                      DropdownMenuItem(
                        value: m.id,
                        child: Row(
                          children: [
                            BarraColor(m.color, alto: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(m.nombre,
                                  overflow: TextOverflow.ellipsis),
                            ),
                          ],
                        ),
                      ),
                  ],
                  onChanged: (v) =>
                      setState(() => _materiaId = v ?? _sinMateria),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.event_outlined),
                    title: const Text('Fecha'),
                    subtitle: Text(formatearFechaLarga(_fecha)),
                    onTap: _elegirFecha,
                  ),
                  ListTile(
                    leading: const Icon(Icons.schedule),
                    title: const Text('Hora'),
                    subtitle: Text(
                        hora == null ? 'Sin hora' : formatearHora(hora)),
                    onTap: _elegirHora,
                    trailing: hora == null
                        ? null
                        : IconButton(
                            tooltip: 'Quitar la hora',
                            onPressed: () => setState(() => _hora = null),
                            icon: const Icon(Icons.close),
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descripcion,
              minLines: 2,
              maxLines: 6,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Descripción (opcional)',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            SeccionAvisos(
              modo: _avisos,
              propios: _propios,
              hora: hora,
              onModo: (m) => setState(() => _avisos = m),
              onPropios: (l) => setState(() => _propios = l),
            ),
            if (existente != null) ...[
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Hecha'),
                value: _estado == EstadoTarea.hecha,
                onChanged: (v) => setState(() => _estado =
                    v ? EstadoTarea.hecha : EstadoTarea.pendiente),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
