import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/avance.dart';
import '../dominio/calculo_notas.dart';
import '../dominio/configuracion_escala.dart';
import '../dominio/materia.dart';
import '../dominio/pensum.dart';
import '../estado/pensum_provider.dart';
import '../estado/providers.dart';
import 'historial_page.dart';
import 'materia_cursada_page.dart';
import 'materia_pensum_form_page.dart';
import 'widgets_materia.dart';

const _verde = Color(0xFF17663A);
const _verdeFondo = Color(0xFFDDF3E4);

/// Pensum por nivel con el estado de cada materia, avance por ciclo y nivel
/// académico (Fase 5). Se abre desde "Ver pensum" en Materias, desde la
/// tarjeta de avance de Hoy y desde Configuración. Sin desbloqueos (D-029).
/// Tocar una materia abre su formulario para corregirla (punto 4).
class PensumPage extends ConsumerWidget {
  const PensumPage({super.key});

  void _abrir(BuildContext context, Widget pagina) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => pagina));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resumen = ref.watch(avanceProvider);
    final escala = escalaActual(ref);
    final materias = switch (ref.watch(todasLasMateriasProvider)) {
      AsyncData(:final value) => value,
      _ => const <Materia>[],
    };
    final promedio = promedioPonderado(materias, escala);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pensum'),
        actions: [
          PopupMenuButton<int>(
            tooltip: 'Más opciones',
            onSelected: (v) => _abrir(
              context,
              v == 0 ? const HistorialPage() : const MateriaCursadaPage(),
            ),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 0, child: Text('Cargar hoja de vida')),
              PopupMenuItem(value: 1, child: Text('Agregar materia cursada')),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: resumen == null
            ? _SinPensum(ref: ref)
            : _Contenido(resumen: resumen, escala: escala, promedio: promedio),
      ),
    );
  }
}

class _SinPensum extends StatelessWidget {
  const _SinPensum({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final cargando = ref.watch(pensumActivoProvider) is AsyncLoading;
    return Center(
      child: cargando
          ? const CircularProgressIndicator()
          : const Padding(
              padding: EdgeInsets.all(24),
              child: Text('No hay pensum cargado.'),
            ),
    );
  }
}

class _Contenido extends StatelessWidget {
  const _Contenido({
    required this.resumen,
    required this.escala,
    required this.promedio,
  });

  final ResumenAvance resumen;
  final ConfiguracionEscala escala;
  final int? promedio;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final r = resumen;

    // Grupos en el orden de la malla: Nivel 1 … 6, Propedéuticas, 7 … 10.
    final grupos = <(int?, List<MateriaPensum>)>[];
    for (final m in r.materias) {
      if (grupos.isEmpty || grupos.last.$1 != m.nivel) {
        grupos.add((m.nivel, [m]));
      } else {
        grupos.last.$2.add(m);
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text('${r.pensum.programa} · pensum ${r.pensum.version}',
            style: tema.textTheme.titleMedium),
        Text(r.pensum.institucion, style: tema.textTheme.bodySmall),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Nivel académico',
                              style: tema.textTheme.titleSmall),
                          Text('Nivel ${r.nivel}',
                              style: tema.textTheme.headlineMedium),
                        ],
                      ),
                    ),
                    if (promedio != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Promedio', style: tema.textTheme.titleSmall),
                          Text(escala.formatear(promedio!),
                              style: tema.textTheme.headlineMedium),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${r.creditosNivel} de ${r.umbralDelNivel} créditos del '
                  'nivel ${r.nivel}: ${r.creditos.aprobados} aprobados + '
                  '${r.creditos.enCurso} en curso',
                  style: tema.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Avance por ciclo', style: tema.textTheme.titleSmall),
                for (final c in r.ciclos) ...[
                  const SizedBox(height: 12),
                  BarraCiclo(avance: c),
                ],
              ],
            ),
          ),
        ),
        for (final (nivel, lista) in grupos)
          _Grupo(
            titulo: nivel == null ? 'Propedéuticas' : 'Nivel $nivel',
            materias: lista,
            resumen: r,
            escala: escala,
          ),
        if (r.fueraDelPensum.isNotEmpty)
          _FueraDelPensum(materias: r.fueraDelPensum, escala: escala),
      ],
    );
  }
}

/// Barra de avance de un ciclo: lo aprobado en color lleno y lo que está en
/// curso en un tono más claro, con el texto debajo (no solo color).
class BarraCiclo extends StatelessWidget {
  const BarraCiclo({super.key, required this.avance, this.compacta = false});

  final AvanceCiclo avance;
  final bool compacta;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final a = avance;
    final total = a.total == 0 ? 1 : a.total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!compacta)
          Text(a.ciclo.nombre, style: tema.textTheme.bodyMedium),
        const SizedBox(height: 6),
        Stack(
          children: [
            LinearProgressIndicator(
              value: ((a.aprobados + a.enCurso) / total).clamp(0.0, 1.0),
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
              color: tema.colorScheme.primary.withValues(alpha: 0.35),
            ),
            LinearProgressIndicator(
              value: (a.aprobados / total).clamp(0.0, 1.0),
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
              backgroundColor: Colors.transparent,
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '${a.aprobados} de ${a.total} créditos · ${a.porcentaje}'
          '${a.enCurso > 0 ? ' · ${a.enCurso} en curso' : ''}',
          style: tema.textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _Grupo extends StatelessWidget {
  const _Grupo({
    required this.titulo,
    required this.materias,
    required this.resumen,
    required this.escala,
  });

  final String titulo;
  final List<MateriaPensum> materias;
  final ResumenAvance resumen;
  final ConfiguracionEscala escala;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final creditos = materias.fold(0, (s, m) => s + m.creditos);
    final aprobadas = materias
        .where((m) => resumen.estados[m.id] == EstadoPensum.aprobada)
        .length;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 4),
            child: Text(
              '${titulo.toUpperCase()} · $creditos créditos · '
              '$aprobadas/${materias.length} aprobadas',
              style: tema.textTheme.labelMedium?.copyWith(
                color: tema.colorScheme.primary,
                letterSpacing: 1.1,
              ),
            ),
          ),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                for (final m in materias)
                  ListTile(
                    dense: true,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => MateriaPensumFormPage(materia: m),
                      ),
                    ),
                    title: Text(m.nombre),
                    subtitle: Text([
                      if (m.codigo != null) m.codigo!,
                      '${m.creditos} créditos',
                      if (m.tipo != TipoMateriaPensum.obligatoria)
                        m.tipo.etiqueta,
                    ].join(' · ')),
                    trailing: _ChipEstado(
                      estado: resumen.estados[m.id] ?? EstadoPensum.pendiente,
                      nota: resumen.notas[m.id],
                      escala: escala,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Estado de una materia del pensum con ícono y texto (D-012).
class _ChipEstado extends StatelessWidget {
  const _ChipEstado({
    required this.estado,
    required this.nota,
    required this.escala,
  });

  final EstadoPensum estado;
  final int? nota;
  final ConfiguracionEscala escala;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final (icono, texto, fondo, color) = switch (estado) {
      EstadoPensum.aprobada => (
          Icons.check_circle_outline,
          nota == null ? 'Aprobada' : 'Aprobada ${escala.formatear(nota!)}',
          _verdeFondo,
          _verde,
        ),
      EstadoPensum.cursando => (
          Icons.play_circle_outline,
          'Cursando',
          tema.colorScheme.primaryContainer,
          tema.colorScheme.onPrimaryContainer,
        ),
      EstadoPensum.pendiente => (
          Icons.radio_button_unchecked,
          'Pendiente',
          tema.colorScheme.surfaceContainerHighest,
          tema.colorScheme.onSurfaceVariant,
        ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, size: 16, color: color),
          const SizedBox(width: 4),
          Text(texto,
              style: tema.textTheme.labelMedium?.copyWith(color: color)),
        ],
      ),
    );
  }
}

class _FueraDelPensum extends StatelessWidget {
  const _FueraDelPensum({required this.materias, required this.escala});

  final List<Materia> materias;
  final ConfiguracionEscala escala;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 4),
            child: Text(
              'FUERA DEL PENSUM · suman para el nivel',
              style: tema.textTheme.labelMedium?.copyWith(
                color: tema.colorScheme.primary,
                letterSpacing: 1.1,
              ),
            ),
          ),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                for (final m in materias)
                  ListTile(
                    dense: true,
                    title: Text(m.nombre),
                    subtitle: Text('${m.creditos} créditos'),
                    trailing: _ChipEstado(
                      estado: m.estado == EstadoMateria.aprobada
                          ? EstadoPensum.aprobada
                          : EstadoPensum.cursando,
                      nota: m.notaFinal,
                      escala: escala,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
