import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/avance.dart';
import '../dominio/pensum.dart';
import '../estado/pensum_provider.dart';
import '../estado/providers.dart';

/// Corregir una materia del pensum: nombre, código, créditos y nivel
/// (punto 4). El tipo y el ciclo se muestran pero no se editan.
class MateriaPensumFormPage extends ConsumerStatefulWidget {
  const MateriaPensumFormPage({super.key, required this.materia});

  final MateriaPensum materia;

  @override
  ConsumerState<MateriaPensumFormPage> createState() =>
      _MateriaPensumFormPageState();
}

class _MateriaPensumFormPageState extends ConsumerState<MateriaPensumFormPage> {
  late final TextEditingController _nombre;
  late final TextEditingController _codigo;
  late final TextEditingController _creditos;
  late int? _nivel;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    final m = widget.materia;
    _nombre = TextEditingController(text: m.nombre);
    _codigo = TextEditingController(text: m.codigo ?? '');
    _creditos = TextEditingController(text: '${m.creditos}');
    _nivel = m.nivel;
  }

  @override
  void dispose() {
    _nombre.dispose();
    _codigo.dispose();
    _creditos.dispose();
    super.dispose();
  }

  Future<void> _guardar(MateriaPensum editada) async {
    setState(() => _guardando = true);
    try {
      await ref.read(baseDatosProvider).guardarMateriaPensum(editada);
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

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    const rojo = Color(0xFF8C1D18);
    const ambar = Color(0xFF8A5A00);
    final original = widget.materia;
    final resumen = ref.watch(avanceProvider);
    final todas = resumen?.materias ?? [original];
    final ciclos = resumen?.pensum.ciclos ?? const <CicloPensum>[];

    final creditos = int.tryParse(_creditos.text.trim());
    final editada = original.corregida(
      nombre: _nombre.text,
      codigo: _codigo.text,
      creditos: creditos ?? 0,
      nivel: _nivel,
    );
    final validacion =
        validarMateriaPensum(editada, todas: todas, ciclos: ciclos);
    final errores = [
      if (creditos == null) 'Escribe los créditos como un número entero.',
      ...validacion.errores.where(
          (e) => creditos != null || !e.startsWith('Los créditos')),
    ];

    // ¿Cambia el nivel académico? Los umbrales salen del pensum (D-015).
    final avisos = [...validacion.avisos];
    if (resumen != null && errores.isEmpty) {
      final umbrales =
          creditosAcumuladosPorNivel(conMateriaCorregida(todas, editada));
      final nuevo = nivelAcademico(umbrales, resumen.creditosNivel);
      if (nuevo != resumen.nivel) {
        avisos.add('Tu nivel académico pasaría de ${resumen.nivel} a $nuevo.');
      }
    }

    final niveles = {
      for (var n = 1; n <= 10; n++) n,
      for (final m in todas) ?m.nivel,
      ?_nivel,
    }.toList()
      ..sort();
    final huboCambios = editada.nombre != original.nombre ||
        editada.codigo != original.codigo ||
        editada.creditos != original.creditos ||
        editada.nivel != original.nivel;
    final puedeGuardar = errores.isEmpty && huboCambios && !_guardando;

    void alCambiar(String _) => setState(() {});

    return Scaffold(
      appBar: AppBar(
        title: const Text('Materia del pensum'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed: puedeGuardar ? () => _guardar(editada) : null,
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
              controller: _nombre,
              onChanged: alCambiar,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _codigo,
              onChanged: alCambiar,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Código (opcional)',
                hintText: 'XRCI03',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _creditos,
                    onChanged: alCambiar,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Créditos',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<int?>(
                    initialValue: _nivel,
                    decoration: const InputDecoration(
                      labelText: 'Nivel',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      const DropdownMenuItem<int?>(
                        value: null,
                        child: Text('Sin nivel'),
                      ),
                      for (final n in niveles)
                        DropdownMenuItem<int?>(value: n, child: Text('$n')),
                    ],
                    onChanged: (v) => setState(() => _nivel = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${original.tipo.etiqueta} · ciclo ${original.ciclo}'
              '${_nivel == null ? ' · sin nivel: se cuenta en el primer nivel '
                  'de su ciclo' : ''}',
              style: tema.textTheme.bodySmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Cambiar los créditos aquí no cambia los de las materias que ya '
              'cursaste o cursas con este vínculo: cada una conserva los suyos.',
              style: tema.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            for (final e in errores)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(e, style: const TextStyle(color: rojo)),
              ),
            for (final a in avisos)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.warning_amber_rounded,
                        size: 18, color: ambar),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(a, style: const TextStyle(color: ambar)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
