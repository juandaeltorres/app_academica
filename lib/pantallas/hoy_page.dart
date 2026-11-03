import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/agenda.dart';
import '../dominio/calculo_notas.dart';
import '../dominio/encabezado_hoy.dart';
import '../dominio/formato_fecha.dart';
import '../dominio/horario.dart';
import '../dominio/materia.dart';
import '../dominio/perfil.dart';
import '../dominio/semestre.dart';
import '../estado/agenda_provider.dart';
import '../estado/horario_provider.dart';
import '../estado/hoy_provider.dart';
import '../estado/navegacion_provider.dart';
import '../estado/pensum_provider.dart';
import '../estado/providers.dart';
import 'agenda_page.dart';
import 'configuracion_page.dart';
import 'horario_page.dart';
import 'materia_detalle_page.dart';
import 'pensum_page.dart';
import 'proyectar_notas_page.dart';
import 'resultado_materia.dart';
import 'widgets_materia.dart';

/// Color de los títulos del tema (D-012): #0E2A4D en claro, #D6E3FF en
/// oscuro. El tema solo usa la semilla, así que se toma de aquí.
Color colorTitulos(ThemeData tema) => tema.brightness == Brightness.dark
    ? const Color(0xFFD6E3FF)
    : const Color(0xFF0E2A4D);

/// Pantalla Hoy. Encabezado con la carrera, sección plegable "Ver avance"
/// (promedios, nivel y avance por ciclo), alertas, clases de hoy y
/// pendientes de los próximos 7 días.
class HoyPage extends ConsumerWidget {
  const HoyPage({super.key});

  void _abrirConfiguracion(BuildContext context, ConfiguracionUsuario actual) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ConfiguracionPage(inicial: actual),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final config = switch (ref.watch(configuracionProvider)) {
      AsyncData(:final value) => value,
      _ => null,
    };
    final nombre = config?.perfil.nombre ?? '';
    final saludo = nombre.isEmpty ? 'Hola' : 'Hola, $nombre';
    final activo = switch (ref.watch(semestresProvider)) {
      AsyncData(:final value) => value.where((s) => s.activo).firstOrNull,
      _ => null,
    };
    final hoy = formatearFechaLarga(DateTime.now());
    final subtitulo =
        activo == null ? 'Sin semestre activo · $hoy' : 'Periodo ${activo.nombre} · $hoy';
    final carrera = nombreCarrera(
      cicloActual: ref.watch(avanceProvider)?.actual?.ciclo.nombre,
      programaPerfil: config?.perfil.programa,
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(saludo, style: tema.textTheme.titleMedium),
                  if (carrera != null)
                    // Sin maxLines ni ellipsis: si es largo, hace salto de línea.
                    Text(
                      carrera,
                      softWrap: true,
                      style: tema.textTheme.headlineMedium?.copyWith(
                        color: colorTitulos(tema),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  const SizedBox(height: 2),
                  Text(subtitulo, style: tema.textTheme.bodyMedium),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Configuración',
              onPressed: config == null
                  ? null
                  : () => _abrirConfiguracion(context, config),
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        if (config != null && !config.perfil.esValido) ...[
          const SizedBox(height: 12),
          Card(
            color: tema.colorScheme.primaryContainer,
            child: ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Configura tu perfil'),
              subtitle: const Text('Tu nombre y la escala de notas'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _abrirConfiguracion(context, config),
            ),
          ),
        ],
        const SizedBox(height: 16),
        _SeccionAvance(semestreActivo: activo),
        const SizedBox(height: 12),
        if (activo?.id case final idActivo?) _Alertas(semestreId: idActivo),
        const SizedBox(height: 20),
        Text('Clases de hoy', style: tema.textTheme.titleMedium),
        const SizedBox(height: 8),
        const _ClasesDeHoy(),
        const SizedBox(height: 20),
        Text('Próximos 7 días', style: tema.textTheme.titleMedium),
        const SizedBox(height: 8),
        const _Pendientes(),
      ],
    );
  }
}

/// Sección plegable "Ver avance" (reemplaza las tarjetas de promedio y de
/// avance). Cerrada: "Nivel 3 · Promedio 4.1". Abierta: promedio acumulado y
/// del semestre activo (D-014), nivel (D-015), barra de cada ciclo (D-032) y
/// "Ver pensum". Solo reorganiza: los cálculos son los de siempre.
/// El estado abierto vive en memoria ([avanceAbiertoProvider]).
class _SeccionAvance extends ConsumerWidget {
  const _SeccionAvance({required this.semestreActivo});

  final Semestre? semestreActivo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final escala = escalaActual(ref);
    final abierta = ref.watch(avanceAbiertoProvider);
    final resumen = ref.watch(avanceProvider);
    final todas = switch (ref.watch(todasLasMateriasProvider)) {
      AsyncData(:final value) => value,
      _ => const <Materia>[],
    };
    final acumulado = promedioPonderado(todas, escala);
    final idActivo = semestreActivo?.id;
    final delSemestre = idActivo == null
        ? null
        : switch (ref.watch(materiasProvider(idActivo))) {
            AsyncData(:final value) => promedioPonderado(value, escala),
            _ => null,
          };

    final linea = resumenAvanceCorto(
      nivel: resumen?.nivel,
      promedio: acumulado == null ? null : escala.formatear(acumulado),
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            leading: const Icon(Icons.insights_outlined),
            title: Text(linea, style: tema.textTheme.titleMedium),
            // Estado por texto y por ícono, no solo color (D-012).
            subtitle: Text(abierta ? 'Ocultar avance' : 'Ver avance'),
            trailing: AnimatedRotation(
              turns: abierta ? 0.5 : 0,
              duration: const Duration(milliseconds: 200),
              child: const Icon(Icons.expand_more),
            ),
            onTap: () => ref.read(avanceAbiertoProvider.notifier).alternar(),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: !abierta
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Divider(height: 1),
                        const SizedBox(height: 12),
                        _FilaDato(
                          titulo: 'Promedio acumulado',
                          valor: acumulado == null
                              ? '—'
                              : escala.formatear(acumulado),
                          detalle: acumulado == null
                              ? 'Aparece cuando cierres tu primera materia'
                              : 'Sobre las materias aprobadas y reprobadas',
                        ),
                        if (semestreActivo != null) ...[
                          const SizedBox(height: 10),
                          _FilaDato(
                            titulo:
                                'Promedio del semestre ${semestreActivo!.nombre}',
                            valor: delSemestre == null
                                ? '—'
                                : escala.formatear(delSemestre),
                            detalle: delSemestre == null
                                ? 'Se calcula al cerrar materias'
                                : null,
                          ),
                        ],
                        if (resumen == null) ...[
                          const SizedBox(height: 10),
                          Text('Sin pensum cargado: el nivel y el avance '
                              'aparecen al cargarlo en Configuración.',
                              style: tema.textTheme.bodySmall),
                        ] else ...[
                          const SizedBox(height: 10),
                          _FilaDato(
                            titulo: 'Nivel académico',
                            valor: 'Nivel ${resumen.nivel}',
                            detalle: '${resumen.creditosNivel} de '
                                '${resumen.umbralDelNivel} créditos del nivel '
                                '${resumen.nivel}: ${resumen.creditos.aprobados} '
                                'aprobados + ${resumen.creditos.enCurso} en curso',
                          ),
                          for (final c in resumen.ciclos) ...[
                            const SizedBox(height: 14),
                            BarraCiclo(avance: c),
                          ],
                        ],
                        const SizedBox(height: 4),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                  builder: (_) => const PensumPage()),
                            ),
                            icon: const Icon(Icons.school_outlined),
                            label: const Text('Ver pensum'),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Un dato de la sección de avance: título y detalle a la izquierda, valor
/// grande a la derecha.
class _FilaDato extends StatelessWidget {
  const _FilaDato({required this.titulo, required this.valor, this.detalle});

  final String titulo;
  final String valor;
  final String? detalle;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo, style: tema.textTheme.titleSmall),
              if (detalle != null)
                Text(detalle!, style: tema.textTheme.bodySmall),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(valor, style: tema.textTheme.titleLarge),
      ],
    );
  }
}

/// Alertas de las materias en curso del semestre activo que están en
/// riesgo o ya no alcanzan para aprobar.
class _Alertas extends ConsumerWidget {
  const _Alertas({required this.semestreId});

  final int semestreId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materias = switch (ref.watch(materiasProvider(semestreId))) {
      AsyncData(:final value) => value,
      _ => const <Materia>[],
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final m in materias)
          if (m.estado == EstadoMateria.enCurso)
            AlertaMateria(
              materia: m,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ProyectarNotasPage(
                    semestreId: semestreId,
                    preelegidas: {m.id!},
                    directo: true,
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

/// Las clases de hoy según el horario del semestre activo. Las que ya
/// pasaron van en gris; la que está en curso (o la siguiente) va resaltada.
/// Se actualiza sola con [relojProvider].
class _ClasesDeHoy extends ConsumerWidget {
  const _ClasesDeHoy();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final ahora = switch (ref.watch(relojProvider)) {
      AsyncData(:final value) => value,
      _ => DateTime.now(),
    };
    final datos = switch (ref.watch(horarioActivoProvider)) {
      AsyncData(:final value) => value,
      _ => null,
    };
    if (datos == null) {
      return Text('Activa un semestre en Materias para ver tus clases.',
          style: tema.textTheme.bodySmall);
    }

    final clases = clasesDeHoy(datos.bloques, datos.materias, ahora);
    if (clases.isEmpty) {
      return const Card(
        child: ListTile(
          leading: Icon(Icons.free_breakfast_outlined),
          title: Text('Hoy no tienes clases'),
        ),
      );
    }
    final conChoque = idsConChoque([
      for (final c in clasesVisibles(datos.bloques, datos.materias)) c.bloque,
    ]);
    final hayEnCurso = clases.any((c) => c.momento == MomentoClase.ahora);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final c in clases)
          ClaseTile(
            clase: c.clase,
            conChoque: conChoque.contains(c.clase.bloque.id),
            atenuada: c.momento == MomentoClase.pasada,
            // Se resalta la que está en curso; si no hay, la siguiente.
            resaltada: c.momento == MomentoClase.ahora ||
                (!hayEnCurso && c.momento == MomentoClase.siguiente),
            etiqueta: switch (c.momento) {
              MomentoClase.pasada => null,
              MomentoClase.ahora => 'Ahora',
              MomentoClase.siguiente ||
              MomentoClase.despues =>
                formatearFaltan(c.faltan!),
            },
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    MateriaDetallePage(materiaId: c.clase.materia.id!),
              ),
            ),
          ),
      ],
    );
  }
}

/// Cuántas filas de pendientes se muestran en Hoy.
const _maxPendientesHoy = 5;

/// Lo pendiente de hoy y los 6 días siguientes (tareas y evaluaciones con
/// fecha), con un resumen de atrasadas y de notas sin registrar arriba.
/// Se actualiza sola al cambiar de día con [relojProvider].
class _Pendientes extends ConsumerWidget {
  const _Pendientes();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final ahora = switch (ref.watch(relojProvider)) {
      AsyncData(:final value) => value,
      _ => DateTime.now(),
    };
    final items = switch (ref.watch(agendaProvider)) {
      AsyncData(:final value) => value,
      _ => null,
    };
    if (items == null) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    void irAgenda() {
      ref.read(vistaAgendaProvider.notifier).elegir(VistaAgenda.lista);
      ref.read(destinoProvider.notifier).ir(Destino.agenda);
    }

    final lista = agruparLista(items, ahora);
    final proximos = proximosDias(items, ahora);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (lista.atrasadas.isNotEmpty)
          _LineaResumen(
            icono: Icons.warning_amber_rounded,
            color: colorAtrasado,
            texto: textoAtrasadas(lista.atrasadas.length),
            onTap: irAgenda,
          ),
        if (lista.sinNota.isNotEmpty)
          _LineaResumen(
            icono: Icons.pending_actions,
            color: colorSinNota,
            texto: textoSinNota(lista.sinNota.length),
            onTap: irAgenda,
          ),
        if (proximos.isEmpty)
          const Card(
            child: ListTile(
              leading: Icon(Icons.task_alt),
              title: Text('Nada pendiente en los próximos 7 días'),
            ),
          ),
        for (final i in proximos.take(_maxPendientesHoy))
          ItemAgendaTile(item: i, fechaCorta: true),
        if (proximos.length > _maxPendientesHoy)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: irAgenda,
              child: Text('Ver todo en la Agenda (${proximos.length})'),
            ),
          ),
        if (proximos.isNotEmpty && proximos.length <= _maxPendientesHoy)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: irAgenda,
              child: Text('Abrir la Agenda',
                  style: TextStyle(color: tema.colorScheme.primary)),
            ),
          ),
      ],
    );
  }
}

/// Una línea de aviso que lleva a la Agenda (atrasadas, notas sin
/// registrar). Con ícono y texto, no solo color (D-012).
class _LineaResumen extends StatelessWidget {
  const _LineaResumen({
    required this.icono,
    required this.color,
    required this.texto,
    required this.onTap,
  });

  final IconData icono;
  final Color color;
  final String texto;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        dense: true,
        leading: Icon(icono, color: color),
        title: Text(texto, style: TextStyle(color: color)),
        trailing: Icon(Icons.chevron_right, color: color),
        onTap: onTap,
      ),
    );
  }
}
