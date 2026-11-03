import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/bloque_horario.dart';
import '../dominio/configuracion_escala.dart';
import '../dominio/evaluacion.dart';
import '../dominio/formato_fecha.dart';
import '../dominio/historial.dart';
import '../dominio/horario.dart';
import '../dominio/materia.dart';
import '../estado/providers.dart';
import 'widgets_materia.dart';

/// Hoja de vida académica incluida en la app (Fase 5).
const rutaHistorialPrevio = 'assets/historial/historial-previo.json';

/// Vista previa de lo que haría cargar la hoja de vida y botón para
/// confirmarlo. No guarda nada hasta "Confirmar y guardar"; si ya está todo
/// cargado, lo dice (el plan sale vacío).
class HistorialPage extends ConsumerStatefulWidget {
  const HistorialPage({super.key});

  @override
  ConsumerState<HistorialPage> createState() => _HistorialPageState();
}

class _HistorialPageState extends ConsumerState<HistorialPage> {
  late final Future<CargaHistorial> _carga = rootBundle
      .loadString(rutaHistorialPrevio)
      .then(leerCargaHistorial);
  bool _guardando = false;

  Future<void> _aplicar(PlanCarga plan) async {
    setState(() => _guardando = true);
    try {
      await ref.read(baseDatosProvider).aplicarCarga(
        plan,
        colores: [for (final c in coloresMateria) c.valor],
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hoja de vida cargada')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo guardar: $e')),
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cargar hoja de vida')),
      body: SafeArea(
        child: FutureBuilder<CargaHistorial>(
          future: _carga,
          builder: (context, snap) {
            if (snap.hasError) {
              final e = snap.error;
              return _Mensaje(
                icono: Icons.error_outline,
                titulo: 'No se pudo leer la hoja de vida',
                texto: e is HistorialInvalido ? e.errores.join('\n') : '$e',
              );
            }
            final carga = snap.data;
            if (carga == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return _Vista(carga, guardando: _guardando, aplicar: _aplicar);
          },
        ),
      ),
    );
  }
}

/// Junta lo que hay en la app, calcula el plan y lo muestra.
class _Vista extends ConsumerWidget {
  const _Vista(this.carga, {required this.guardando, required this.aplicar});

  final CargaHistorial carga;
  final bool guardando;
  final Future<void> Function(PlanCarga) aplicar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    T? valor<T>(AsyncValue<T> v) => switch (v) {
          AsyncData(:final value) => value,
          _ => null,
        };
    final escala = escalaActual(ref);
    final pensum = valor(ref.watch(pensumActivoProvider));
    if (pensum == null) {
      return const _Mensaje(
        icono: Icons.account_tree_outlined,
        titulo: 'Primero hace falta el pensum',
        texto: 'La hoja de vida se compara con el pensum cargado.',
      );
    }
    final materiasPensum = valor(ref.watch(materiasPensumProvider(pensum.id!)));
    final semestres = valor(ref.watch(semestresProvider));
    final materias = valor(ref.watch(todasLasMateriasProvider));
    final evaluaciones = valor(ref.watch(todasLasEvaluacionesProvider));
    final bloques = valor(ref.watch(todosLosBloquesProvider));
    if (materiasPensum == null ||
        semestres == null ||
        materias == null ||
        evaluaciones == null ||
        bloques == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final plan = planCarga(
      carga,
      materiasPensum: materiasPensum,
      semestres: semestres,
      materias: materias,
      evaluaciones: evaluaciones,
      escala: escala,
      bloques: bloques,
    );

    // Choques del semestre actual tal como quedaría (D-021: solo avisan).
    final idActual = plan.renombrarSemestre?.$1.id ??
        semestres
            .where((s) => s.nombre.trim() == plan.semestreActual)
            .firstOrNull
            ?.id;
    final enCurso = {
      for (final m in materias)
        if (m.semestreId == idActual && apareceEnHorario(m)) m.id,
    };
    final cruces = choques(horarioTrasCarga(plan, [
      for (final b in bloques)
        if (enCurso.contains(b.materiaId)) b,
    ]));

    return _Plan(
      carga: carga,
      plan: plan,
      escala: escala,
      materias: materias,
      choques: cruces.length,
      guardando: guardando,
      aplicar: aplicar,
    );
  }
}

class _Plan extends StatelessWidget {
  const _Plan({
    required this.carga,
    required this.plan,
    required this.escala,
    required this.materias,
    required this.choques,
    required this.guardando,
    required this.aplicar,
  });

  final CargaHistorial carga;
  final PlanCarga plan;
  final ConfiguracionEscala escala;
  final List<Materia> materias;

  /// Cuántos choques tendría el horario del semestre actual.
  final int choques;
  final bool guardando;
  final Future<void> Function(PlanCarga) aplicar;

  String _nota(int? n) => n == null ? '—' : escala.formatear(n);

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    const rojo = Color(0xFF8C1D18);
    const ambar = Color(0xFF8A5A00);
    const verde = Color(0xFF17663A);
    final promedios = promediosDeCarga(plan, materias, escala);

    if (plan.errores.isEmpty && plan.vacio) {
      return _Mensaje(
        icono: Icons.check_circle_outline,
        color: verde,
        titulo: 'La hoja de vida ya está cargada',
        texto: 'No hay nada nuevo que guardar.\n'
            'Promedio acumulado: ${_nota(promedios.antes)}',
      );
    }

    final porPeriodo = <String, List<MateriaHistorica>>{};
    for (final h in plan.historicas) {
      porPeriodo.putIfAbsent(h.periodo, () => []).add(h);
    }
    final renombrar = plan.renombrarSemestre;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (carga.fuente.isNotEmpty)
                Text(carga.fuente, style: tema.textTheme.bodySmall),
              const SizedBox(height: 8),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.functions),
                  title: Text('Promedio acumulado: ${_nota(promedios.antes)} '
                      '→ ${_nota(promedios.despues)}'),
                  subtitle: const Text('Cuentan las materias aprobadas y reprobadas'),
                ),
              ),
              if (plan.errores.isNotEmpty)
                _Seccion(
                  titulo: 'No se puede cargar',
                  icono: Icons.error_outline,
                  color: rojo,
                  filas: [for (final e in plan.errores) _Fila(e)],
                ),
              _Seccion(
                titulo: 'Diferencias con el pensum',
                icono: plan.diferencias.isEmpty
                    ? Icons.check_circle_outline
                    : Icons.warning_amber_rounded,
                color: plan.diferencias.isEmpty ? verde : ambar,
                filas: plan.diferencias.isEmpty
                    ? const [
                        _Fila('Ninguna: nombres y créditos coinciden con el '
                            'pensum.'),
                      ]
                    : [for (final d in plan.diferencias) _Fila(d)],
              ),
              if (plan.pensum.isNotEmpty)
                _Seccion(
                  titulo: 'Pensum: ${plan.pensum.length} materias se corrigen',
                  icono: Icons.account_tree_outlined,
                  filas: [
                    for (final c in plan.pensum)
                      _Fila(
                        c.nombre ?? c.materia.nombre,
                        detalle: [
                          if (c.codigo != null) 'código ${c.codigo}',
                          if (c.nombre != null) 'antes: ${c.materia.nombre}',
                        ].join(' · '),
                      ),
                  ],
                ),
              if (renombrar != null ||
                  plan.semestresNuevos.isNotEmpty ||
                  plan.fechasActual != null)
                _Seccion(
                  titulo: 'Semestres',
                  icono: Icons.date_range_outlined,
                  filas: [
                    if (renombrar != null)
                      _Fila('"${renombrar.$1.nombre}" se renombra a '
                          '"${renombrar.$2}"'),
                    for (final s in plan.semestresNuevos)
                      _Fila('Se crea $s',
                          detalle: s == plan.semestreActual
                              ? 'semestre actual'
                              : 'cerrado, sin fechas'),
                    if (plan.fechasActual case final f?)
                      _Fila(
                        'Fechas de ${plan.semestreActual}: '
                        '${_fecha(f.inicio)} – ${_fecha(f.fin)}',
                      ),
                  ],
                ),
              for (final p in porPeriodo.entries)
                _Seccion(
                  titulo: '${p.key}: ${p.value.length} materias · '
                      '${p.value.fold(0, (s, h) => s + h.creditos)} créditos',
                  icono: Icons.history_edu_outlined,
                  filas: [
                    for (final h in p.value)
                      _Fila(
                        h.nombre,
                        detalle: '${h.creditos} créditos · '
                            '${h.aprobada ? 'Aprobada' : 'Reprobada'}',
                        valor: _nota(h.nota),
                        colorValor: h.aprobada ? verde : rojo,
                      ),
                  ],
                ),
              if (plan.cambios.isNotEmpty || plan.nuevas.isNotEmpty)
                _Seccion(
                  titulo: 'Semestre ${plan.semestreActual}',
                  icono: Icons.school_outlined,
                  filas: [
                    if (choques > 0)
                      _Fila(
                        '⚠ El horario quedaría con $choques '
                        '${choques == 1 ? 'choque' : 'choques'} '
                        '(solo es un aviso).',
                      ),
                    for (final c in plan.cambios)
                      _Fila(
                        c.materia.nombre,
                        detalle: [
                          if (c.vincular) 'se vincula a ${c.pensum.nombre}',
                          if (c.nombre != null) 'se llamará ${c.nombre}',
                          if (c.creditos != null)
                            'créditos ${c.materia.creditos} → ${c.creditos}',
                          if (c.docente != null)
                            'docente: ${c.materia.docente.isEmpty ? '—' : c.materia.docente} → ${c.docente}',
                          if (c.notas.isNotEmpty) _notas(c.notas),
                          if (c.horario case final h?) ...[
                            c.horarioAntes.isEmpty
                                ? 'horario nuevo:'
                                : 'horario: reemplaza ${c.horarioAntes.length} '
                                    '${c.horarioAntes.length == 1 ? 'clase' : 'clases'} por:',
                            ..._clases(h),
                          ],
                        ].join('\n'),
                      ),
                    for (final n in plan.nuevas)
                      _Fila(
                        'Nueva: ${n.nombre}',
                        detalle: [
                          '${n.creditos} créditos · en curso',
                          if (n.docente.isNotEmpty) 'docente: ${n.docente}',
                          if (n.notas.isNotEmpty) _notas(n.notas),
                          if (n.horario.isEmpty)
                            'sin horario'
                          else ...[
                            'horario:',
                            ..._clases(n.horario),
                          ],
                        ].join('\n'),
                      ),
                  ],
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: plan.sePuedeAplicar && !guardando
                  ? () => aplicar(plan)
                  : null,
              icon: guardando
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: const Text('Confirmar y guardar'),
            ),
          ),
        ),
      ],
    );
  }

  String _fecha(DateTime? f) => f == null ? '—' : formatearFecha(f);

  /// "  Martes 20:00 – 22:00 · K-401 · Fraternidad", en orden de día y hora.
  List<String> _clases(List<BloqueHorario> clases) => [
        for (final b in ordenarBloques(clases))
          '  ${nombreDia(b.dia)} ${b.rango}'
              '${b.salon.isEmpty ? '' : ' · ${b.salon}'}',
      ];

  /// "Nota 1-3: 20 % 0.0 · 20 % 3.3 · 20 % 4.5"
  String _notas(List<NotaCargada> notas) =>
      'Nota 1-${notas.length}: ${[
        for (final n in notas)
          '${formatearPorcentaje(n.porcentaje)} ${escala.formatear(n.nota)}',
      ].join(' · ')}';
}

class _Seccion extends StatelessWidget {
  const _Seccion({
    required this.titulo,
    required this.icono,
    required this.filas,
    this.color,
  });

  final String titulo;
  final IconData icono;
  final List<Widget> filas;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: Row(
                children: [
                  Icon(icono, size: 20, color: color ?? tema.colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(titulo, style: tema.textTheme.titleSmall),
                  ),
                ],
              ),
            ),
            ...filas,
          ],
        ),
      ),
    );
  }
}

class _Fila extends StatelessWidget {
  const _Fila(this.texto, {this.detalle = '', this.valor, this.colorValor});

  final String texto;
  final String detalle;
  final String? valor;
  final Color? colorValor;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(44, 4, 16, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(texto, style: tema.textTheme.bodyMedium),
                if (detalle.isNotEmpty)
                  Text(detalle, style: tema.textTheme.bodySmall),
              ],
            ),
          ),
          if (valor != null)
            Text(
              valor!,
              style: tema.textTheme.titleSmall?.copyWith(
                color: colorValor,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
        ],
      ),
    );
  }
}

class _Mensaje extends StatelessWidget {
  const _Mensaje({
    required this.icono,
    required this.titulo,
    required this.texto,
    this.color,
  });

  final IconData icono;
  final String titulo;
  final String texto;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icono, size: 48, color: color ?? tema.colorScheme.primary),
            const SizedBox(height: 12),
            Text(titulo,
                style: tema.textTheme.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(texto, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
