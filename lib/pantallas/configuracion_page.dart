import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/configuracion_escala.dart';
import '../dominio/pensum.dart';
import '../dominio/perfil.dart';
import '../dominio/recordatorio.dart';
import '../dominio/redondeo.dart';
import '../estado/avisos_provider.dart';
import '../estado/providers.dart';
import 'pensum_page.dart';
import 'recordatorio_dialogo.dart';

/// Perfil, escala de notas y recordatorios. Se abre desde el ícono de
/// ajustes de Hoy. Perfil y escala se guardan con "Guardar"; los
/// recordatorios se guardan al momento.
class ConfiguracionPage extends ConsumerStatefulWidget {
  const ConfiguracionPage({super.key, required this.inicial});

  final ConfiguracionUsuario inicial;

  @override
  ConsumerState<ConfiguracionPage> createState() => _ConfiguracionPageState();
}

class _ConfiguracionPageState extends ConsumerState<ConfiguracionPage> {
  late final TextEditingController _nombre;
  late final TextEditingController _institucion;
  late final TextEditingController _programa;
  late final TextEditingController _minima;
  late final TextEditingController _maxima;
  late final TextEditingController _aprobatoria;
  late int _decimales;
  late ModoRedondeo _modo;
  late bool _intermedias;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    final perfil = widget.inicial.perfil;
    final escala = widget.inicial.escala;
    _nombre = TextEditingController(text: perfil.nombre);
    _institucion = TextEditingController(text: perfil.institucion);
    _programa = TextEditingController(text: perfil.programa);
    _minima = TextEditingController(text: escala.formatear(escala.notaMinima));
    _maxima = TextEditingController(text: escala.formatear(escala.notaMaxima));
    _aprobatoria =
        TextEditingController(text: escala.formatear(escala.notaAprobatoria));
    _decimales = escala.decimales;
    _modo = escala.modo;
    _intermedias = escala.redondearIntermedias;
  }

  @override
  void dispose() {
    for (final c in [
      _nombre,
      _institucion,
      _programa,
      _minima,
      _maxima,
      _aprobatoria,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _aplicarPlantilla(ConfiguracionEscala p) {
    setState(() {
      _minima.text = p.formatear(p.notaMinima);
      _maxima.text = p.formatear(p.notaMaxima);
      _aprobatoria.text = p.formatear(p.notaAprobatoria);
      _decimales = p.decimales;
      _modo = p.modo;
      _intermedias = p.redondearIntermedias;
    });
  }

  /// La escala tal como está escrita; null si algún número no se puede leer.
  ConfiguracionEscala? _escalaEscrita() {
    final minima = parsearCentesimas(_minima.text);
    final maxima = parsearCentesimas(_maxima.text);
    final aprobatoria = parsearCentesimas(_aprobatoria.text);
    if (minima == null || maxima == null || aprobatoria == null) return null;
    return ConfiguracionEscala(
      notaMinima: minima,
      notaMaxima: maxima,
      notaAprobatoria: aprobatoria,
      decimales: _decimales,
      modo: _modo,
      redondearIntermedias: _intermedias,
    );
  }

  Future<void> _guardar(Perfil perfil, ConfiguracionEscala escala) async {
    setState(() => _guardando = true);
    try {
      await ref.read(baseDatosProvider).guardarConfiguracion(perfil, escala);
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
    final colorError = tema.colorScheme.error;

    final perfil = Perfil(
      nombre: _nombre.text.trim(),
      institucion: _institucion.text.trim(),
      programa: _programa.text.trim(),
    );
    final escala = _escalaEscrita();
    final errores = escala?.validar() ?? const <ErrorEscala>{};
    // Solo deja de ser null si la escala se puede leer y es válida.
    final escalaLista = (escala != null && errores.isEmpty) ? escala : null;
    final puedeGuardar =
        perfil.esValido && escalaLista != null && !_guardando;

    void alCambiar(String _) => setState(() {});

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed: puedeGuardar
                  ? () => _guardar(perfil, escalaLista)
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
            const _Titulo('Perfil'),
            TextField(
              controller: _nombre,
              onChanged: alCambiar,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Nombre',
                border: const OutlineInputBorder(),
                helperText: perfil.esValido ? null : 'Obligatorio',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _institucion,
              onChanged: alCambiar,
              decoration: const InputDecoration(
                labelText: 'Institución',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _programa,
              onChanged: alCambiar,
              decoration: const InputDecoration(
                labelText: 'Programa',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            const _Titulo('Escala de notas'),
            Wrap(
              spacing: 8,
              children: [
                ActionChip(
                  label: const Text('ITM 0–5'),
                  onPressed: () => _aplicarPlantilla(ConfiguracionEscala.itm),
                ),
                ActionChip(
                  label: const Text('0–10'),
                  onPressed: () => _aplicarPlantilla(ConfiguracionEscala.diez),
                ),
                ActionChip(
                  label: const Text('0–100'),
                  onPressed: () => _aplicarPlantilla(ConfiguracionEscala.cien),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _CampoNota('Mínima', _minima, alCambiar)),
                const SizedBox(width: 8),
                Expanded(child: _CampoNota('Máxima', _maxima, alCambiar)),
                const SizedBox(width: 8),
                Expanded(child: _CampoNota('Aprueba con', _aprobatoria, alCambiar)),
              ],
            ),
            if (escala == null)
              _MensajeError(
                'Escribe números con máximo 2 decimales.',
                colorError,
              ),
            for (final e in errores) _MensajeError(e.mensaje, colorError),
            const SizedBox(height: 16),
            Text('Decimales', style: tema.textTheme.labelLarge),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('0')),
                ButtonSegment(value: 1, label: Text('1')),
                ButtonSegment(value: 2, label: Text('2')),
              ],
              selected: {_decimales},
              onSelectionChanged: (s) => setState(() => _decimales = s.first),
            ),
            const SizedBox(height: 16),
            Text('Redondeo', style: tema.textTheme.labelLarge),
            const SizedBox(height: 8),
            SegmentedButton<ModoRedondeo>(
              segments: const [
                ButtonSegment(
                  value: ModoRedondeo.redondear,
                  label: Text('Redondear'),
                ),
                ButtonSegment(
                  value: ModoRedondeo.truncar,
                  label: Text('Truncar'),
                ),
              ],
              selected: {_modo},
              onSelectionChanged: (s) => setState(() => _modo = s.first),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Redondear notas intermedias'),
              subtitle: const Text(
                'Evaluaciones compuestas, como un seguimiento de varios quices',
              ),
              value: _intermedias,
              onChanged: (v) => setState(() => _intermedias = v),
            ),
            const SizedBox(height: 8),
            if (escalaLista != null) _VistaPrevia(escalaLista),
            const SizedBox(height: 24),
            const _Titulo('Pensum'),
            const _EstadoPensum(),
            const SizedBox(height: 24),
            const _Titulo('Recordatorios'),
            const _EstadoPermisos(),
            const SizedBox(height: 8),
            const _RecordatoriosGlobales(),
          ],
        ),
      ),
    );
  }
}

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        texto.toUpperCase(),
        style: tema.textTheme.labelMedium?.copyWith(
          color: tema.colorScheme.primary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _CampoNota extends StatelessWidget {
  const _CampoNota(this.etiqueta, this.controller, this.alCambiar);

  final String etiqueta;
  final TextEditingController controller;
  final ValueChanged<String> alCambiar;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: alCambiar,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: etiqueta,
        border: const OutlineInputBorder(),
      ),
    );
  }
}

class _MensajeError extends StatelessWidget {
  const _MensajeError(this.texto, this.color);

  final String texto;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(texto, style: TextStyle(color: color)),
    );
  }
}

class _VistaPrevia extends StatelessWidget {
  const _VistaPrevia(this.escala);

  final ConfiguracionEscala escala;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final ejemplos = ejemplosRedondeo(escala);
    return Card(
      color: tema.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Vista previa', style: tema.textTheme.titleSmall),
            const SizedBox(height: 8),
            for (final e in ejemplos)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Icon(
                      e.aprueba ? Icons.check_circle_outline : Icons.cancel_outlined,
                      size: 18,
                      color: e.aprueba
                          ? const Color(0xFF17663A)
                          : const Color(0xFF8C1D18),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${e.original} → ${e.redondeada} · '
                      '${e.aprueba ? 'aprueba' : 'no aprueba'}',
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Text(
              'Aprueba con ${escala.formatear(escala.notaAprobatoria)} '
              'de ${escala.formatear(escala.notaMaxima)}',
              style: tema.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// Permiso de notificaciones y alarmas exactas. Se vuelve a consultar al
/// regresar a la app (por si el usuario los cambió en los ajustes).
class _EstadoPermisos extends ConsumerStatefulWidget {
  const _EstadoPermisos();

  @override
  ConsumerState<_EstadoPermisos> createState() => _EstadoPermisosState();
}

class _EstadoPermisosState extends ConsumerState<_EstadoPermisos>
    with WidgetsBindingObserver {
  bool? _permitidas;
  bool? _exactas;
  bool _negado = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _consultar();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _consultar(refrescar: true);
  }

  Future<void> _consultar({bool refrescar = false}) async {
    final n = ref.read(notificacionesProvider);
    final permitidas = await n.permitidas();
    final exactas = await n.exactasPermitidas();
    if (!mounted) return;
    // Si cambió el permiso de exactas, se reprograma con el modo nuevo.
    if (refrescar && exactas != _exactas) await n.refrescar();
    if (!mounted) return;
    setState(() {
      _permitidas = permitidas;
      _exactas = exactas;
    });
  }

  Future<void> _pedirPermiso() async {
    final ok = await ref.read(notificacionesProvider).pedirPermiso();
    if (!mounted) return;
    setState(() => _negado = !ok);
    await _consultar();
  }

  @override
  Widget build(BuildContext context) {
    const rojo = Color(0xFF8C1D18);
    const verde = Color(0xFF17663A);
    final permitidas = _permitidas;
    final exactas = _exactas;
    if (permitidas == null || exactas == null) return const SizedBox.shrink();

    return Card(
      child: Column(
        children: [
          if (permitidas)
            const ListTile(
              leading: Icon(Icons.notifications_active_outlined, color: verde),
              title: Text('Notificaciones activadas'),
            )
          else
            ListTile(
              leading: const Icon(Icons.notifications_off_outlined, color: rojo),
              title: const Text('Notificaciones desactivadas'),
              subtitle: Text(_negado
                  ? 'Android ya no muestra el diálogo. Actívalas en Ajustes '
                      '› Aplicaciones › app_academica › Notificaciones.'
                  : 'Toca para permitirlas. Sin este permiso no sale ningún '
                      'aviso.'),
              onTap: _pedirPermiso,
            ),
          ListTile(
            leading: Icon(
              exactas ? Icons.alarm_on : Icons.alarm_outlined,
              color: exactas ? verde : null,
            ),
            title: const Text('Avisos a la hora exacta'),
            subtitle: Text(exactas
                ? 'Activado'
                : 'Desactivado: los avisos pueden llegar unos minutos tarde. '
                    'Toca para activarlo en Android.'),
            onTap: exactas
                ? null
                : () => ref.read(notificacionesProvider).pedirExactas(),
          ),
        ],
      ),
    );
  }
}

/// Los recordatorios globales: se aplican a toda tarea o evaluación con
/// fecha que use la configuración global (D-026). Máximo 5.
class _RecordatoriosGlobales extends ConsumerWidget {
  const _RecordatoriosGlobales();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final db = ref.read(baseDatosProvider);
    final globales = switch (ref.watch(recordatoriosGlobalesProvider)) {
      AsyncData(:final value) => value,
      _ => null,
    };
    if (globales == null) return const SizedBox.shrink();

    Future<void> editar(Recordatorio? r) async {
      final nuevo = await editarRecordatorio(context, existente: r);
      if (nuevo != null) await db.guardarRecordatorio(nuevo);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Se aplican a todas las tareas y evaluaciones con fecha, salvo las '
          'que tengan avisos propios.',
          style: tema.textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
        if (globales.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text('Sin recordatorios: no saldrá ningún aviso global.',
                style: tema.textTheme.bodyMedium),
          )
        else
          Card(
            child: Column(
              children: [
                for (final r in globales)
                  ListTile(
                    leading: const Icon(Icons.notifications_outlined),
                    title: Text(r.descripcion),
                    onTap: () => editar(r),
                    trailing: IconButton(
                      tooltip: 'Quitar',
                      icon: const Icon(Icons.close),
                      onPressed: () => db.eliminarRecordatorio(r.id!),
                    ),
                  ),
              ],
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: puedeAgregarRecordatorio(globales.length)
                ? () => editar(null)
                : null,
            icon: const Icon(Icons.add),
            label: Text(puedeAgregarRecordatorio(globales.length)
                ? 'Recordatorio'
                : 'Máximo $maxRecordatorios recordatorios'),
          ),
        ),
      ],
    );
  }
}

/// Qué pensum está cargado (Fase 5). Si la importación falló, muestra por qué.
class _EstadoPensum extends ConsumerWidget {
  const _EstadoPensum();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const rojo = Color(0xFF8C1D18);
    final importacion = ref.watch(importarPensumInicialProvider);
    if (importacion case AsyncError(:final error)) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.error_outline, color: rojo),
          title: const Text('No se pudo cargar el pensum'),
          subtitle: Text(
            error is PensumInvalido ? error.errores.join('\n') : '$error',
          ),
        ),
      );
    }

    final pensum = switch (ref.watch(pensumActivoProvider)) {
      AsyncData(:final value) => value,
      _ => null,
    };
    if (pensum == null) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.account_tree_outlined),
          title: Text(importacion is AsyncData
              ? 'Sin pensum cargado'
              : 'Cargando pensum…'),
        ),
      );
    }

    final materias = switch (ref.watch(materiasPensumProvider(pensum.id!))) {
      AsyncData(:final value) => value,
      _ => const <MateriaPensum>[],
    };
    final total = materias.fold(0, (suma, m) => suma + m.creditos);
    final porCiclo = creditosPorCiclo(pensum.ciclos, materias);
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: const Icon(Icons.account_tree_outlined),
            title: Text('${pensum.programa} · pensum ${pensum.version}'),
            subtitle: Text([
              pensum.institucion,
              '${materias.length} materias · $total créditos',
              for (final c in pensum.ciclos)
                '${c.nombre}: ${porCiclo[c.id] ?? 0} de ${c.creditosTotales} '
                    'créditos',
            ].join('\n')),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: TextButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const PensumPage()),
              ),
              icon: const Icon(Icons.account_tree_outlined),
              label: const Text('Ver pensum'),
            ),
          ),
        ],
      ),
    );
  }
}
