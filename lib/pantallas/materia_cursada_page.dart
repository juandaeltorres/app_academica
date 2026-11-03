import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/historial.dart';
import '../dominio/materia.dart';
import '../dominio/pensum.dart';
import '../dominio/redondeo.dart';
import '../dominio/semestre.dart';
import '../estado/providers.dart';
import 'selector_materia_pensum.dart';
import 'widgets_materia.dart';

/// Registrar a mano una materia que ya se cursó (antes de usar la app):
/// periodo, materia (del pensum o fuera de él) y nota final. Queda cerrada,
/// aprobada o reprobada según la escala; si el periodo no existe, se crea.
class MateriaCursadaPage extends ConsumerStatefulWidget {
  const MateriaCursadaPage({super.key});

  @override
  ConsumerState<MateriaCursadaPage> createState() => _MateriaCursadaPageState();
}

class _MateriaCursadaPageState extends ConsumerState<MateriaCursadaPage> {
  final _periodo = TextEditingController();
  final _nombre = TextEditingController();
  final _creditos = TextEditingController();
  final _nota = TextEditingController();
  MateriaPensum? _pensum;
  bool _guardando = false;

  @override
  void dispose() {
    for (final c in [_periodo, _nombre, _creditos, _nota]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _elegir(List<MateriaPensum> materias, Set<int> aprobadas) async {
    final eleccion = await elegirMateriaPensum(
      context,
      materias: materias,
      aprobadas: aprobadas,
      actual: _pensum?.id,
    );
    if (eleccion == null || !mounted) return;
    setState(() => _pensum = eleccion.materia);
  }

  Future<void> _guardar(Materia materia) async {
    setState(() => _guardando = true);
    try {
      await ref.read(baseDatosProvider).agregarMateriaCursada(
        _periodo.text,
        materia,
        colores: [for (final c in coloresMateria) c.valor],
      );
      if (!mounted) return;
      final mensajero = ScaffoldMessenger.of(context);
      Navigator.of(context).pop();
      mensajero.showSnackBar(SnackBar(
        content: Text('${materia.nombre} guardada en ${_periodo.text.trim()}'),
      ));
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
    const verde = Color(0xFF17663A);
    const rojo = Color(0xFF8C1D18);
    const ambar = Color(0xFF8A5A00);
    final escala = escalaActual(ref);
    final materiasPensum = materiasDelPensum(ref);
    final aprobadas = pensumAprobadas(ref);
    final materias = switch (ref.watch(todasLasMateriasProvider)) {
      AsyncData(:final value) => value,
      _ => const <Materia>[],
    };
    final semestres = switch (ref.watch(semestresProvider)) {
      AsyncData(:final value) => value,
      _ => const <Semestre>[],
    };

    final pensum = _pensum;
    final nota = parsearCentesimas(_nota.text);
    final creditos = int.tryParse(_creditos.text.trim());
    final validacion = validarMateriaCursada(
      periodo: _periodo.text,
      pensum: pensum,
      nombre: _nombre.text,
      creditos: creditos,
      nota: nota,
      materias: materias,
      semestres: semestres,
      escala: escala,
    );
    final lista = validacion.errores.isEmpty && nota != null
        ? materiaCursada(
            pensum: pensum,
            nombre: _nombre.text,
            creditos: creditos,
            nota: nota,
            escala: escala,
          )
        : null;
    // Los errores se muestran solo cuando ya se escribió algo.
    final escribio = [_periodo, _nombre, _creditos, _nota]
        .any((c) => c.text.trim().isNotEmpty);

    void alCambiar(String _) => setState(() {});

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar materia cursada'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed:
                  lista != null && !_guardando ? () => _guardar(lista) : null,
              child: const Text('Guardar'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Para materias que cursaste antes de usar la app. Quedan '
              'cerradas con su nota final y cuentan en el promedio, el avance '
              'y el nivel.',
              style: tema.textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _periodo,
              onChanged: alCambiar,
              decoration: const InputDecoration(
                labelText: 'Periodo',
                hintText: '2025-1',
                helperText: 'Si no existe, se crea como semestre cerrado.',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            CampoMateriaPensum(
              elegida: pensum,
              onTap: () => _elegir(materiasPensum, aprobadas),
            ),
            if (pensum == null) ...[
              const SizedBox(height: 12),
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
                controller: _creditos,
                onChanged: alCambiar,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Créditos',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: _nota,
              onChanged: alCambiar,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Nota final',
                hintText: escala.formatear(escala.notaAprobatoria),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (lista != null)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  lista.estado == EstadoMateria.aprobada
                      ? Icons.check_circle_outline
                      : Icons.cancel_outlined,
                  color:
                      lista.estado == EstadoMateria.aprobada ? verde : rojo,
                ),
                title: Text('Quedará ${lista.estado.etiqueta.toLowerCase()} '
                    'con ${escala.formatear(lista.notaFinal!)}'),
                subtitle: Text('${lista.nombre} · ${lista.creditos} créditos'),
              ),
            if (escribio)
              for (final e in validacion.errores)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(e, style: const TextStyle(color: rojo)),
                ),
            for (final a in validacion.avisos)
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
