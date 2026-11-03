import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/avance.dart';
import '../dominio/bloque_horario.dart';
import '../dominio/formato_fecha.dart';
import '../dominio/historial.dart';
import '../dominio/horario.dart';
import '../dominio/materia.dart';
import '../dominio/matricula.dart';
import '../dominio/pensum.dart';
import '../dominio/semestre.dart';
import '../estado/pensum_provider.dart';
import '../estado/providers.dart';
import 'clase_campos.dart';
import 'widgets_materia.dart';

/// Pasos del flujo "Nuevo semestre" (D-013 con el ajuste de D-029).
enum _Paso {
  periodo('Periodo'),
  pensum('Materias del pensum'),
  fuera('Fuera del pensum'),
  horario('Docente y horario'),
  resumen('Resumen');

  const _Paso(this.titulo);
  final String titulo;
}

/// Flujo guiado para matricular un semestre. No guarda nada hasta
/// "Confirmar"; devuelve el id del semestre creado.
class NuevoSemestrePage extends ConsumerStatefulWidget {
  const NuevoSemestrePage({super.key});

  @override
  ConsumerState<NuevoSemestrePage> createState() => _NuevoSemestrePageState();
}

class _NuevoSemestrePageState extends ConsumerState<NuevoSemestrePage> {
  _Paso _paso = _Paso.periodo;
  final _periodo = TextEditingController();
  bool _periodoSugerido = false;
  DateTime? _inicio;
  DateTime? _fin;
  bool _activo = true;
  final _elegidas = <int>{}; // ids de materias del pensum
  final _fuera = <MateriaMatricula>[];

  /// Docente y clases de las materias del pensum elegidas (por su id). Las
  /// de fuera del pensum los guardan en [_fuera].
  final _detalles = <int, ({String docente, List<BloqueHorario> clases})>{};
  String _filtro = '';
  bool _guardando = false;

  @override
  void dispose() {
    _periodo.dispose();
    super.dispose();
  }

  /// Las elegidas: primero las del pensum (en el orden de la malla) y
  /// después las de fuera, cada una con su docente y sus clases.
  List<MateriaMatricula> _materias(List<MateriaPensum> pensum) => [
        for (final m in pensum)
          if (_elegidas.contains(m.id))
            switch (_detalles[m.id]) {
              final d? => MateriaMatricula.delPensum(m)
                  .conDocenteYClases(d.docente, d.clases),
              null => MateriaMatricula.delPensum(m),
            },
        ..._fuera,
      ];

  /// Guarda docente y clases de [m] (del pensum o de fuera).
  void _actualizar(MateriaMatricula m, String docente,
      List<BloqueHorario> clases) {
    setState(() {
      final id = m.pensum?.id;
      if (id != null) {
        _detalles[id] = (docente: docente, clases: clases);
      } else {
        final j = _fuera.indexOf(m);
        if (j >= 0) _fuera[j] = m.conDocenteYClases(docente, clases);
      }
    });
  }

  Future<void> _agregarClases(MateriaMatricula m) async {
    final nuevas = await pedirClases(context);
    if (nuevas == null || !mounted) return;
    _actualizar(m, m.docente, ordenarBloques([...m.clases, ...nuevas]));
  }

  Future<void> _editarClase(MateriaMatricula m, int indice) async {
    final editada = await pedirClases(context, inicial: m.clases[indice]);
    if (editada == null || !mounted) return;
    final copia = [...m.clases]..[indice] = editada.single;
    _actualizar(m, m.docente, ordenarBloques(copia));
  }

  Future<void> _elegirFecha({required bool inicio}) async {
    final actual = inicio ? _inicio : _fin;
    final hoy = DateTime.now();
    final f = await showDatePicker(
      context: context,
      initialDate: actual ?? (inicio ? hoy : _inicio ?? hoy),
      firstDate: DateTime(hoy.year - 5),
      lastDate: DateTime(hoy.year + 5),
    );
    if (f == null || !mounted) return;
    setState(() => inicio ? _inicio = f : _fin = f);
  }

  Future<void> _agregarFuera() async {
    final nueva = await showDialog<MateriaMatricula>(
      context: context,
      builder: (_) => const _DialogoFuera(),
    );
    if (nueva != null && mounted) setState(() => _fuera.add(nueva));
  }

  Future<void> _confirmar(List<MateriaMatricula> materias) async {
    setState(() => _guardando = true);
    try {
      final id = await ref.read(baseDatosProvider).matricular(
            Semestre(
              nombre: _periodo.text.trim(),
              fechaInicio: _inicio,
              fechaFin: _fin,
              activo: _activo,
            ),
            materias,
            colores: [for (final c in coloresMateria) c.valor],
          );
      if (!mounted) return;
      Navigator.of(context).pop(id);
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
    T? valor<T>(AsyncValue<T> v) => switch (v) {
          AsyncData(:final value) => value,
          _ => null,
        };
    final semestres = valor(ref.watch(semestresProvider)) ?? const [];
    final materias = valor(ref.watch(todasLasMateriasProvider)) ?? const [];
    final avance = ref.watch(avanceProvider);
    final pensum = avance?.materias ?? const <MateriaPensum>[];

    if (!_periodoSugerido && valor(ref.watch(semestresProvider)) != null) {
      _periodoSugerido = true;
      _periodo.text = siguientePeriodo(
        semestres.map((s) => s.nombre),
        hoy: DateTime.now(),
      );
    }

    final elegidas = _materias(pensum);
    final resumen = resumenMatricula(
      elegidas: elegidas,
      materias: materias,
      pensum: pensum,
      semestres: semestres,
      activo: _activo,
    );
    final errorNombre =
        errorPeriodo(_periodo.text, semestres.map((s) => s.nombre));
    final errorFechas = _inicio != null && _fin != null && _fin!.isBefore(_inicio!)
        ? 'La fecha de fin no puede ser anterior a la de inicio.'
        : null;
    final periodoListo = errorNombre == null && errorFechas == null;

    final pasos = _Paso.values;
    final i = pasos.indexOf(_paso);
    final ultimo = i == pasos.length - 1;

    final cuerpo = switch (_paso) {
      _Paso.periodo => _pasoPeriodo(errorNombre, errorFechas),
      _Paso.pensum => _pasoPensum(avance, materias),
      _Paso.fuera => _pasoFuera(),
      _Paso.horario => _pasoHorario(elegidas),
      _Paso.resumen => _pasoResumen(elegidas, resumen),
    };

    return PopScope(
      canPop: i == 0,
      onPopInvokedWithResult: (salio, _) {
        if (!salio) setState(() => _paso = pasos[i - 1]);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Nuevo semestre · ${i + 1} de ${pasos.length}'),
        ),
        body: SafeArea(child: cuerpo),
        bottomNavigationBar: SafeArea(
          child: Material(
            elevation: 3,
            color: Theme.of(context).colorScheme.surfaceContainer,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '${elegidas.length} '
                    '${elegidas.length == 1 ? 'materia' : 'materias'} · '
                    '${resumen.creditos} créditos · nivel resultante '
                    '${resumen.nivel}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (i > 0)
                        TextButton.icon(
                          onPressed: _guardando
                              ? null
                              : () => setState(() => _paso = pasos[i - 1]),
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Atrás'),
                        ),
                      const Spacer(),
                      if (ultimo)
                        FilledButton.icon(
                          onPressed: periodoListo && !_guardando
                              ? () => _confirmar(elegidas)
                              : null,
                          icon: const Icon(Icons.check),
                          label: const Text('Confirmar'),
                        )
                      else
                        FilledButton.icon(
                          onPressed: _paso == _Paso.periodo && !periodoListo
                              ? null
                              : () => setState(() => _paso = pasos[i + 1]),
                          icon: const Icon(Icons.arrow_forward),
                          label: Text(pasos[i + 1].titulo),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------ Paso 1

  Widget _pasoPeriodo(String? errorNombre, String? errorFechas) {
    final tema = Theme.of(context);
    Widget fecha(String etiqueta, DateTime? valor, {required bool inicio}) =>
        Expanded(
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: etiqueta,
              border: const OutlineInputBorder(),
              suffixIcon: valor == null
                  ? const Icon(Icons.event)
                  : IconButton(
                      tooltip: 'Quitar',
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(
                          () => inicio ? _inicio = null : _fin = null),
                    ),
            ),
            child: InkWell(
              onTap: () => _elegirFecha(inicio: inicio),
              child: Text(valor == null ? 'Opcional' : formatearFecha(valor)),
            ),
          ),
        );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(_Paso.periodo.titulo, style: tema.textTheme.titleLarge),
        const SizedBox(height: 16),
        TextField(
          controller: _periodo,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: 'Nombre',
            hintText: '2027-1',
            border: const OutlineInputBorder(),
            errorText: errorNombre,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            fecha('Inicio', _inicio, inicio: true),
            const SizedBox(width: 12),
            fecha('Fin', _fin, inicio: false),
          ],
        ),
        if (errorFechas != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(errorFechas,
                style: TextStyle(color: tema.colorScheme.error)),
          ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Marcarlo como activo'),
          subtitle: const Text(
              'Sus materias aparecen en Hoy, Horario, Agenda y en el nivel'),
          value: _activo,
          onChanged: (v) => setState(() => _activo = v),
        ),
      ],
    );
  }

  // ------------------------------------------------------------ Paso 2

  Widget _pasoPensum(ResumenAvance? avance, List<Materia> materias) {
    final tema = Theme.of(context);
    if (avance == null) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('No hay pensum cargado: agrega tus materias en el paso '
              'siguiente, "Fuera del pensum".'),
        ),
      );
    }
    final opciones = opcionesMatricula(avance.materias, materias, avance.estados);
    final f = normalizarNombre(_filtro);
    final visibles = [
      for (final o in opciones)
        if (f.isEmpty ||
            normalizarNombre(o.materia.nombre).contains(f) ||
            (o.materia.codigo ?? '').toLowerCase().contains(f))
          o,
    ];

    Widget titulo(String t) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            t.toUpperCase(),
            style: tema.textTheme.labelMedium?.copyWith(
              color: tema.colorScheme.primary,
              letterSpacing: 1.1,
            ),
          ),
        );

    final filas = <Widget>[];
    String? grupo;
    for (final o in visibles) {
      final m = o.materia;
      final g = o.repetir
          ? 'Para repetir'
          : m.nivel == null
              ? 'Propedéuticas'
              : 'Nivel ${m.nivel}';
      if (g != grupo) {
        filas.add(titulo(g));
        grupo = g;
      }
      filas.add(CheckboxListTile(
        value: _elegidas.contains(m.id),
        onChanged: (v) => setState(
            () => v == true ? _elegidas.add(m.id!) : _elegidas.remove(m.id)),
        title: Text(m.nombre),
        subtitle: Text([
          if (m.codigo != null) m.codigo!,
          '${m.creditos} créditos',
          if (o.repetir) 'reprobada antes',
        ].join(' · ')),
        controlAffinity: ListTileControlAffinity.leading,
        dense: true,
      ));
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_Paso.pensum.titulo, style: tema.textTheme.titleLarge),
              Text(
                'Todas tus pendientes y las reprobadas. Vas en el nivel '
                '${avance.nivel}.',
                style: tema.textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              TextField(
                onChanged: (v) => setState(() => _filtro = v),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Buscar por nombre o código',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: opciones.isEmpty
              ? const Center(child: Text('No tienes materias pendientes.'))
              : ListView(children: filas),
        ),
      ],
    );
  }

  // ------------------------------------------------------------ Paso 3

  Widget _pasoFuera() {
    final tema = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(_Paso.fuera.titulo, style: tema.textTheme.titleLarge),
        Text(
          'Opcional: cursos que no están en el pensum (ej. una electiva '
          'libre). Suman créditos para el nivel.',
          style: tema.textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        if (_fuera.isNotEmpty)
          Card(
            child: Column(
              children: [
                for (var j = 0; j < _fuera.length; j++)
                  ListTile(
                    leading: const Icon(Icons.link_off),
                    title: Text(_fuera[j].nombre),
                    subtitle: Text('${_fuera[j].creditos} créditos'),
                    trailing: IconButton(
                      tooltip: 'Quitar',
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(() => _fuera.removeAt(j)),
                    ),
                  ),
              ],
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: _agregarFuera,
            icon: const Icon(Icons.add),
            label: const Text('Agregar materia'),
          ),
        ),
      ],
    );
  }

  // ------------------------------------------------------------ Paso 4

  Widget _pasoHorario(List<MateriaMatricula> elegidas) {
    final tema = Theme.of(context);
    // Choques entre todas las clases del semestre nuevo (D-021).
    final cruces = choquesMatricula(elegidas);
    // choca[i][j]: la clase j de la materia i se cruza con alguna otra.
    final choca = [
      for (var i = 0; i < elegidas.length; i++)
        [
          for (var j = 0; j < elegidas[i].clases.length; j++)
            [
              for (var i2 = 0; i2 < elegidas.length; i2++)
                for (var j2 = 0; j2 < elegidas[i2].clases.length; j2++)
                  if ((i2 != i || j2 != j) &&
                      elegidas[i].clases[j]
                          .seCruzaCon(elegidas[i2].clases[j2]))
                    true,
            ].isNotEmpty,
        ],
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(_Paso.horario.titulo, style: tema.textTheme.titleLarge),
        Text(
          'Opcional: puedes dejarlo vacío y completarlo después desde '
          'Materias u Horario. Cada clase tiene su día, hora y salón.',
          style: tema.textTheme.bodySmall,
        ),
        if (cruces.isNotEmpty) ...[
          const SizedBox(height: 8),
          AvisoChoque(
            lineas: cruces,
            pie: 'Puedes confirmar igual si es a propósito.',
          ),
        ],
        if (elegidas.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Text('No elegiste materias.'),
          ),
        for (final (i, m) in elegidas.indexed)
          Card(
            margin: const EdgeInsets.only(top: 12),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${m.nombre} · ${m.creditos} cr.',
                      style: tema.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: TextFormField(
                      key: ValueKey('docente-${m.pensum?.id ?? m.nombre}'),
                      initialValue: m.docente,
                      textCapitalization: TextCapitalization.words,
                      onChanged: (v) => _actualizar(m, v, m.clases),
                      decoration: const InputDecoration(
                        labelText: 'Docente (opcional)',
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  for (var j = 0; j < m.clases.length; j++)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      onTap: () => _editarClase(m, j),
                      leading: choca[i][j]
                          ? const Tooltip(
                              message: 'Se cruza con otra clase',
                              child: Icon(Icons.warning_amber_rounded,
                                  color: colorAviso),
                            )
                          : const Icon(Icons.schedule),
                      title: Text(
                          '${nombreDia(m.clases[j].dia)} · ${m.clases[j].rango}'),
                      subtitle: m.clases[j].salon.isEmpty
                          ? null
                          : Text(m.clases[j].salon),
                      trailing: IconButton(
                        tooltip: 'Quitar clase',
                        icon: const Icon(Icons.close),
                        onPressed: () => _actualizar(
                            m, m.docente, [...m.clases]..removeAt(j)),
                      ),
                    ),
                  TextButton.icon(
                    onPressed: () => _agregarClases(m),
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar clase'),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // ------------------------------------------------------------ Resumen

  Widget _pasoResumen(List<MateriaMatricula> elegidas, ResumenMatricula r) {
    final tema = Theme.of(context);
    const ambar = Color(0xFF8A5A00);
    final fechas = [
      if (_inicio case final i?) formatearFecha(i),
      if (_fin case final f?) formatearFecha(f),
    ].join(' – ');
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(_Paso.resumen.titulo, style: tema.textTheme.titleLarge),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.date_range_outlined),
            title: Text(_periodo.text.trim()),
            subtitle: Text([
              if (fechas.isNotEmpty) fechas,
              _activo ? 'Quedará activo' : 'No quedará activo',
            ].join(' · ')),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.trending_up),
            title: Text('Nivel ${r.nivelAntes} → ${r.nivel}'),
            subtitle: Text('${r.creditosNivel.aprobados} aprobados + '
                '${r.creditosNivel.enCurso} en curso = '
                '${r.creditosNivel.aprobados + r.creditosNivel.enCurso} '
                'créditos'),
          ),
        ),
        if (elegidas.isNotEmpty)
          Card(
            child: Column(
              children: [
                for (final m in elegidas)
                  ListTile(
                    dense: true,
                    leading: Icon(m.pensum == null
                        ? Icons.link_off
                        : Icons.account_tree_outlined),
                    title: Text(m.nombre),
                    subtitle: Text([
                      '${m.creditos} créditos',
                      ?m.pensum?.codigo,
                      if (m.pensum == null) 'fuera del pensum',
                      if (m.docente.isNotEmpty) m.docente,
                      m.clases.isEmpty
                          ? 'sin horario'
                          : '${m.clases.length} '
                              '${m.clases.length == 1 ? 'clase' : 'clases'}',
                    ].join(' · ')),
                  ),
                ListTile(
                  dense: true,
                  title: Text('Total: ${r.creditos} créditos',
                      style: tema.textTheme.titleSmall),
                ),
              ],
            ),
          ),
        for (final a in r.avisos)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.warning_amber_rounded, size: 18, color: ambar),
                const SizedBox(width: 6),
                Expanded(child: Text(a, style: const TextStyle(color: ambar))),
              ],
            ),
          ),
      ],
    );
  }
}

/// Pide nombre y créditos de una materia fuera del pensum.
class _DialogoFuera extends StatefulWidget {
  const _DialogoFuera();

  @override
  State<_DialogoFuera> createState() => _DialogoFueraState();
}

class _DialogoFueraState extends State<_DialogoFuera> {
  final _nombre = TextEditingController();
  final _creditos = TextEditingController();

  @override
  void dispose() {
    _nombre.dispose();
    _creditos.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final creditos = int.tryParse(_creditos.text.trim());
    final error = errorMateriaFuera(_nombre.text, creditos);
    final escribio =
        _nombre.text.trim().isNotEmpty || _creditos.text.trim().isNotEmpty;
    return AlertDialog(
      title: const Text('Materia fuera del pensum'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nombre,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(labelText: 'Nombre'),
          ),
          TextField(
            controller: _creditos,
            onChanged: (_) => setState(() {}),
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Créditos',
              errorText: escribio ? error : null,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: error == null
              ? () => Navigator.of(context).pop(MateriaMatricula(
                    nombre: _nombre.text.trim(),
                    creditos: creditos!,
                  ))
              : null,
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}
