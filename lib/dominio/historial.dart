import 'dart:convert';

import 'bloque_horario.dart';
import 'calculo_notas.dart';
import 'configuracion_escala.dart';
import 'evaluacion.dart';
import 'materia.dart';
import 'pensum.dart';
import 'semestre.dart';

/// Formato del archivo de historial que la app sabe leer.
const int formatoHistorialSoportado = 1;

// ------------------------------------------------------------------- Nombres

const _tildes = {
  'á': 'a', 'à': 'a', 'ä': 'a', 'â': 'a',
  'é': 'e', 'è': 'e', 'ë': 'e', 'ê': 'e',
  'í': 'i', 'ì': 'i', 'ï': 'i', 'î': 'i',
  'ó': 'o', 'ò': 'o', 'ö': 'o', 'ô': 'o',
  'ú': 'u', 'ù': 'u', 'ü': 'u', 'û': 'u',
  'ñ': 'n',
};

/// "ÁLGEBRA  Lineal." → "algebra lineal": minúsculas, sin tildes ni signos.
String normalizarNombre(String nombre) {
  final b = StringBuffer();
  for (final letra in nombre.toLowerCase().split('')) {
    final sinTilde = _tildes[letra] ?? letra;
    b.write(RegExp(r'[a-z0-9]').hasMatch(sinTilde) ? sinTilde : ' ');
  }
  return b.toString().trim().split(RegExp(r'\s+')).join(' ');
}

/// Palabras que no ayudan a distinguir materias.
const _palabrasVacias = {
  'de', 'del', 'la', 'el', 'los', 'las', 'y', 'e', 'para', 'a', 'en',
  'laboratorio',
};

/// Palabras clave de un nombre: sin palabras vacías y sin la "s" final
/// ("Estructuras de datos." → {estructura, dato}).
Set<String> _claves(String nombre) => {
      for (final p in normalizarNombre(nombre).split(' '))
        if (p.isNotEmpty && !_palabrasVacias.contains(p))
          p.length > 3 && p.endsWith('s') ? p.substring(0, p.length - 1) : p,
    };

/// La materia del pensum que corresponde a [nombre], o null si no hay una
/// sola clara. Primero busca las mismas palabras clave; si no hay, una cuyas
/// palabras contengan a las otras (o al revés), siempre que sea única.
MateriaPensum? sugerirMateriaPensum(
  String nombre,
  Iterable<MateriaPensum> materias,
) {
  final buscadas = _claves(nombre);
  if (buscadas.isEmpty) return null;
  final iguales = [
    for (final m in materias)
      if (_mismoConjunto(_claves(m.nombre), buscadas)) m,
  ];
  if (iguales.length == 1) return iguales.single;
  if (iguales.length > 1) return null;
  final parecidas = [
    for (final m in materias)
      if (_claves(m.nombre).containsAll(buscadas) ||
          buscadas.containsAll(_claves(m.nombre)))
        m,
  ];
  return parecidas.length == 1 ? parecidas.single : null;
}

bool _mismoConjunto(Set<String> a, Set<String> b) =>
    a.length == b.length && a.containsAll(b);

// --------------------------------------------------------- Archivo de carga

/// Una nota del semestre actual: porcentaje y nota en centésimas.
class NotaCargada {
  const NotaCargada(this.porcentaje, this.nota);
  final int porcentaje;
  final int nota;
}

/// Una materia del archivo, con el nombre tal como lo trae la universidad.
class MateriaCargada {
  const MateriaCargada({
    required this.clave,
    required this.nombre,
    this.nota,
    this.creditos,
    this.evaluaciones = const [],
    this.renombrar = false,
    this.docente,
    this.horario,
  });

  /// Clave de la materia del pensum (ej. "calculo-integral").
  final String clave;
  final String nombre;

  /// Nota final en centésimas (materias de periodos anteriores).
  final int? nota;

  /// Créditos según la universidad; null = los del pensum.
  final int? creditos;

  /// Notas registradas (semestre actual).
  final List<NotaCargada> evaluaciones;

  /// Si la materia ya existe en la app, ¿le pongo el nombre del pensum?
  final bool renombrar;

  /// Docente según la universidad; null = no cambia.
  final String? docente;

  /// Clases según la universidad (con `materiaId` 0); null = el horario de
  /// la app no se toca.
  final List<BloqueHorario>? horario;
}

class PeriodoCargado {
  const PeriodoCargado(this.nombre, this.materias);
  final String nombre;
  final List<MateriaCargada> materias;
}

/// Lo que trae el archivo de historial (hoja de vida académica).
class CargaHistorial {
  const CargaHistorial({
    this.fuente = '',
    this.codigos = const {},
    this.nombresPensum = const {},
    this.periodos = const [],
    this.semestreActual,
    this.nombresAnteriores = const [],
    this.actuales = const [],
    this.fechaInicioActual,
    this.fechaFinActual,
  });

  final String fuente;

  /// Clave de la materia del pensum → código de la universidad.
  final Map<String, String> codigos;

  /// Clave de la materia del pensum → nombre corregido.
  final Map<String, String> nombresPensum;

  /// Periodos ya cursados, con su nota final.
  final List<PeriodoCargado> periodos;

  /// Nombre del semestre en curso (ej. "2026-2").
  final String? semestreActual;

  /// Otros nombres con los que puede estar guardado ("2026 - 2").
  final List<String> nombresAnteriores;
  final List<MateriaCargada> actuales;

  /// Fechas del semestre actual según la universidad (solo el día).
  final DateTime? fechaInicioActual;
  final DateTime? fechaFinActual;
}

class HistorialInvalido implements Exception {
  const HistorialInvalido(this.errores);
  final List<String> errores;

  @override
  String toString() => 'Historial inválido:\n- ${errores.join('\n- ')}';
}

/// "miércoles" → 3 … "domingo" → 7 (como `DateTime.weekday`); null si no
/// es un día.
int? diaDesdeTexto(Object? v) {
  if (v is int) return v >= 1 && v <= 7 ? v : null;
  if (v is! String) return null;
  final i = [for (final d in nombresDias) normalizarNombre(d)]
      .indexOf(normalizarNombre(v));
  return i < 0 ? null : i + 1;
}

/// "18:00" → 1080, "8:05" → 485, "24:00" → 1440; null si no es una hora.
int? minutosDesdeTexto(Object? v) {
  if (v is! String) return null;
  final m = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(v.trim());
  if (m == null) return null;
  final h = int.parse(m.group(1)!);
  final min = int.parse(m.group(2)!);
  if (min > 59 || h * 60 + min > minutosPorDia) return null;
  return h * 60 + min;
}

/// "2026-08-03" → 3 de agosto de 2026 a medianoche; null si no es fecha.
DateTime? fechaDesdeTexto(Object? v) {
  if (v is! String) return null;
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(v.trim());
  if (m == null) return null;
  final f = DateTime(int.parse(m.group(1)!), int.parse(m.group(2)!),
      int.parse(m.group(3)!));
  return f.month == int.parse(m.group(2)!) ? f : null;
}

bool _mismoDia(DateTime? a, DateTime? b) =>
    a == null || b == null
        ? a == b
        : a.year == b.year && a.month == b.month && a.day == b.day;

/// Las clases como texto comparable, sin importar el orden ni los ids.
List<String> _firmaHorario(Iterable<BloqueHorario> bloques) => [
      for (final b in bloques)
        '${b.dia}|${b.inicio}|${b.fin}|${b.salon.trim()}',
    ]..sort();

bool _mismoHorario(Iterable<BloqueHorario> a, Iterable<BloqueHorario> b) {
  final x = _firmaHorario(a);
  final y = _firmaHorario(b);
  if (x.length != y.length) return false;
  for (var i = 0; i < x.length; i++) {
    if (x[i] != y[i]) return false;
  }
  return true;
}

/// Número del JSON (3.5 o 3) a centésimas (350). null si no es número.
int? _centesimas(Object? v) => v is num ? (v * 100).round() : null;

/// Lee y valida el archivo de historial. Si algo falla, lanza
/// [HistorialInvalido] con todos los errores.
CargaHistorial leerCargaHistorial(String texto) {
  final Object? raiz;
  try {
    raiz = jsonDecode(texto);
  } on FormatException {
    throw const HistorialInvalido(['El archivo no es un JSON válido.']);
  }
  if (raiz is! Map<String, dynamic>) {
    throw const HistorialInvalido(['El archivo no tiene la forma esperada.']);
  }
  final Map<String, dynamic> datos = raiz;
  if (datos['formatoVersion'] != formatoHistorialSoportado) {
    throw HistorialInvalido([
      'El formato ${datos['formatoVersion']} no está soportado (la app lee '
          'el formato $formatoHistorialSoportado).',
    ]);
  }

  final errores = <String>[];

  Map<String, String> mapaDeTextos(Object? v, String campo) {
    if (v == null) return const {};
    if (v is Map<String, dynamic> && v.values.every((x) => x is String)) {
      return {
        for (final e in v.entries) e.key: (e.value as String).trim(),
      };
    }
    errores.add('"$campo" debe asociar claves con textos.');
    return const {};
  }

  MateriaCargada? materia(Object? v, String donde, {required bool actual}) {
    if (v is! Map<String, dynamic>) {
      errores.add('$donde: no es una materia.');
      return null;
    }
    final clave = v['clave'];
    final nombre = v['nombre'];
    if (clave is! String || clave.trim().isEmpty) {
      errores.add('$donde: falta "clave".');
      return null;
    }
    final aqui = '$donde ($clave)';
    if (nombre is! String || nombre.trim().isEmpty) {
      errores.add('$aqui: falta "nombre".');
      return null;
    }
    final nota = _centesimas(v['nota']);
    if (!actual && nota == null) {
      errores.add('$aqui: falta la nota final.');
      return null;
    }
    final creditos = v['creditos'];
    if (creditos != null && (creditos is! int || creditos < 1)) {
      errores.add('$aqui: "creditos" debe ser un entero desde 1.');
      return null;
    }
    final notas = <NotaCargada>[];
    final lista = v['evaluaciones'] ?? const [];
    if (lista is! List) {
      errores.add('$aqui: "evaluaciones" debe ser una lista.');
      return null;
    }
    for (final e in lista) {
      final porcentaje = e is Map ? _centesimas(e['porcentaje']) : null;
      final notaEval = e is Map ? _centesimas(e['nota']) : null;
      if (porcentaje == null ||
          porcentaje <= 0 ||
          porcentaje > porcentajeCompleto ||
          notaEval == null) {
        errores.add('$aqui: cada evaluación necesita porcentaje (mayor que 0 '
            'y hasta 100) y nota.');
        return null;
      }
      notas.add(NotaCargada(porcentaje, notaEval));
    }
    if (sumaPorcentajesCargados(notas) > porcentajeCompleto) {
      errores.add('$aqui: los porcentajes pasan del 100 %.');
      return null;
    }
    final docente = v['docente'];
    if (docente != null && docente is! String) {
      errores.add('$aqui: "docente" debe ser un texto.');
      return null;
    }
    List<BloqueHorario>? horario;
    final clases = v['horario'];
    if (clases != null) {
      if (clases is! List) {
        errores.add('$aqui: "horario" debe ser una lista.');
        return null;
      }
      horario = [];
      for (final c in clases) {
        final dia = c is Map ? diaDesdeTexto(c['dia']) : null;
        final inicio = c is Map ? minutosDesdeTexto(c['inicio']) : null;
        final fin = c is Map ? minutosDesdeTexto(c['fin']) : null;
        final salon = c is Map && c['salon'] is String ? c['salon'] as String : '';
        final bloque = dia == null || inicio == null || fin == null
            ? null
            : BloqueHorario(
                materiaId: 0,
                dia: dia,
                inicio: inicio,
                fin: fin,
                salon: salon.trim(),
              );
        if (bloque == null || !bloque.esValido) {
          errores.add('$aqui: cada clase necesita día, inicio y fin válidos '
              '(fin después del inicio).');
          return null;
        }
        horario.add(bloque);
      }
    }
    return MateriaCargada(
      clave: clave.trim(),
      nombre: nombre.trim(),
      nota: nota,
      creditos: creditos as int?,
      evaluaciones: notas,
      renombrar: v['renombrar'] == true,
      docente: (docente as String?)?.trim(),
      horario: horario,
    );
  }

  List<MateriaCargada> materias(Object? v, String donde, {required bool actual}) {
    if (v is! List) {
      errores.add('$donde: falta la lista de materias.');
      return const [];
    }
    final res = <MateriaCargada>[];
    final vistas = <String>{};
    for (var i = 0; i < v.length; i++) {
      final m = materia(v[i], '$donde, materia ${i + 1}', actual: actual);
      if (m == null) continue;
      if (!vistas.add(m.clave)) {
        errores.add('$donde: la materia "${m.clave}" está repetida.');
        continue;
      }
      res.add(m);
    }
    return res;
  }

  final pensum = datos['pensum'];
  final codigos =
      mapaDeTextos(pensum is Map ? pensum['codigos'] : null, 'pensum.codigos');
  final nombres =
      mapaDeTextos(pensum is Map ? pensum['nombres'] : null, 'pensum.nombres');

  final periodos = <PeriodoCargado>[];
  final listaPeriodos = datos['periodos'] ?? const [];
  if (listaPeriodos is! List) {
    errores.add('"periodos" debe ser una lista.');
  } else {
    for (final p in listaPeriodos) {
      final nombre = p is Map ? p['nombre'] : null;
      if (nombre is! String || nombre.trim().isEmpty) {
        errores.add('Hay un periodo sin nombre.');
        continue;
      }
      if (periodos.any((x) => x.nombre == nombre.trim())) {
        errores.add('El periodo "$nombre" está repetido.');
        continue;
      }
      periodos.add(PeriodoCargado(
        nombre.trim(),
        materias((p as Map)['materias'], 'Periodo $nombre', actual: false),
      ));
    }
  }

  String? semestreActual;
  DateTime? inicioActual;
  DateTime? finActual;
  var anteriores = const <String>[];
  var actuales = const <MateriaCargada>[];
  final actual = datos['semestreActual'];
  if (actual is Map<String, dynamic>) {
    final nombre = actual['nombre'];
    if (nombre is! String || nombre.trim().isEmpty) {
      errores.add('"semestreActual" no tiene nombre.');
    } else {
      semestreActual = nombre.trim();
      final otros = actual['nombresAnteriores'];
      if (otros is List) anteriores = [for (final o in otros) '$o'];
      for (final campo in ['fechaInicio', 'fechaFin']) {
        if (actual[campo] != null && fechaDesdeTexto(actual[campo]) == null) {
          errores.add('"$campo" debe ser una fecha AAAA-MM-DD.');
        }
      }
      inicioActual = fechaDesdeTexto(actual['fechaInicio']);
      finActual = fechaDesdeTexto(actual['fechaFin']);
      if (inicioActual != null &&
          finActual != null &&
          finActual.isBefore(inicioActual)) {
        errores.add('La fecha de fin del semestre es anterior a la de inicio.');
      }
      actuales = materias(actual['materias'], 'Semestre $semestreActual',
          actual: true);
      if (periodos.any((p) => p.nombre == semestreActual)) {
        errores.add('El semestre actual "$semestreActual" también está en '
            'los periodos cursados.');
      }
    }
  } else if (actual != null) {
    errores.add('"semestreActual" no tiene la forma esperada.');
  }

  if (errores.isNotEmpty) throw HistorialInvalido(errores);
  return CargaHistorial(
    fuente: datos['fuente'] is String ? datos['fuente'] as String : '',
    codigos: codigos,
    nombresPensum: nombres,
    periodos: periodos,
    semestreActual: semestreActual,
    nombresAnteriores: anteriores,
    actuales: actuales,
    fechaInicioActual: inicioActual,
    fechaFinActual: finActual,
  );
}

int sumaPorcentajesCargados(Iterable<NotaCargada> notas) =>
    notas.fold(0, (s, n) => s + n.porcentaje);

// --------------------------------------------------------------------- Plan

/// Código o nombre nuevo de una materia del pensum (null = no cambia).
class CambioPensum {
  const CambioPensum(this.materia, {this.codigo, this.nombre});
  final MateriaPensum materia;
  final String? codigo;
  final String? nombre;
}

/// Una materia ya cursada que se crea cerrada con su nota final.
class MateriaHistorica {
  const MateriaHistorica({
    required this.periodo,
    required this.pensum,
    required this.nombre,
    required this.creditos,
    required this.nota,
    required this.aprobada,
  });

  final String periodo;
  final MateriaPensum pensum;

  /// Nombre con el que se guarda (el del pensum, ya corregido).
  final String nombre;
  final int creditos;
  final int nota;
  final bool aprobada;
}

/// Cambios a una materia que ya está en la app (null = no cambia).
class CambioMateria {
  const CambioMateria(
    this.materia, {
    required this.pensum,
    this.vincular = false,
    this.creditos,
    this.nombre,
    this.notas = const [],
    this.docente,
    this.horario,
    this.horarioAntes = const [],
  });

  final Materia materia;
  final MateriaPensum pensum;
  final bool vincular;
  final int? creditos;
  final String? nombre;
  final String? docente;

  /// Clases nuevas: reemplazan a [horarioAntes] (null = no cambia).
  final List<BloqueHorario>? horario;
  final List<BloqueHorario> horarioAntes;

  /// Se agregan solo si la materia no tiene evaluaciones.
  final List<NotaCargada> notas;
}

/// Una materia del semestre actual que no está en la app y se crea en curso.
class MateriaNueva {
  const MateriaNueva({
    required this.pensum,
    required this.nombre,
    required this.creditos,
    required this.notas,
    this.docente = '',
    this.horario = const [],
  });

  final MateriaPensum pensum;
  final String nombre;
  final int creditos;
  final List<NotaCargada> notas;
  final String docente;
  final List<BloqueHorario> horario;
}

/// Todo lo que haría cargar el archivo, comparado con lo que ya hay.
/// Si se aplica y se vuelve a calcular, queda vacío (no duplica).
class PlanCarga {
  const PlanCarga({
    this.errores = const [],
    this.diferencias = const [],
    this.pensum = const [],
    this.renombrarSemestre,
    this.semestreActual,
    this.semestresNuevos = const [],
    this.historicas = const [],
    this.cambios = const [],
    this.nuevas = const [],
    this.fechasActual,
  });

  /// Impiden aplicar (ej. una clave que no está en el pensum).
  final List<String> errores;

  /// Diferencias entre la universidad y el pensum (no impiden aplicar).
  final List<String> diferencias;
  final List<CambioPensum> pensum;

  /// Semestre que cambia de nombre y su nombre nuevo.
  final (Semestre, String)? renombrarSemestre;

  /// Nombre del semestre actual (para guardar ahí cambios y nuevas).
  final String? semestreActual;

  /// Periodos que no existen y se crean (cerrados, sin fechas).
  final List<String> semestresNuevos;
  final List<MateriaHistorica> historicas;
  final List<CambioMateria> cambios;
  final List<MateriaNueva> nuevas;

  /// Fechas nuevas del semestre actual (null = no cambian).
  final ({DateTime? inicio, DateTime? fin})? fechasActual;

  bool get vacio =>
      fechasActual == null &&
      pensum.isEmpty &&
      renombrarSemestre == null &&
      semestresNuevos.isEmpty &&
      historicas.isEmpty &&
      cambios.isEmpty &&
      nuevas.isEmpty;

  bool get sePuedeAplicar => errores.isEmpty && !vacio;
}

/// Compara el archivo con lo que hay en la app y dice qué cambiaría.
///
/// - Pensum: fija códigos y nombres que sean distintos.
/// - Semestre actual: lo busca por nombre o por un nombre anterior (y lo
///   renombra); si no existe, lo crea.
/// - Periodos cursados: crea el semestre si falta y cada materia cerrada,
///   salvo que ya esté (vinculada o con el mismo nombre) en ese semestre.
/// - Semestre actual: si la materia ya está (vinculada o por nombre), la
///   vincula y corrige créditos y nombre; sus notas se agregan solo si no
///   tiene evaluaciones. Si no está, la crea en curso con sus notas.
PlanCarga planCarga(
  CargaHistorial carga, {
  required List<MateriaPensum> materiasPensum,
  required List<Semestre> semestres,
  required List<Materia> materias,
  required List<Evaluacion> evaluaciones,
  required ConfiguracionEscala escala,
  List<BloqueHorario> bloques = const [],
}) {
  final errores = <String>[];
  final diferencias = <String>[];
  final porClave = {for (final m in materiasPensum) m.clave: m};

  MateriaPensum? buscar(String clave, String donde) {
    final m = porClave[clave];
    if (m == null) errores.add('$donde: "$clave" no está en el pensum.');
    return m;
  }

  // Pensum: códigos y nombres.
  final pensum = <CambioPensum>[];
  final claves = {...carga.codigos.keys, ...carga.nombresPensum.keys};
  for (final clave in claves) {
    final m = buscar(clave, 'Pensum');
    if (m == null) continue;
    final codigo = carga.codigos[clave];
    final nombre = carga.nombresPensum[clave];
    final cambiaCodigo = codigo != null && codigo != m.codigo;
    final cambiaNombre = nombre != null && nombre != m.nombre;
    if (cambiaCodigo || cambiaNombre) {
      pensum.add(CambioPensum(m,
          codigo: cambiaCodigo ? codigo : null,
          nombre: cambiaNombre ? nombre : null));
    }
  }

  /// Nombre de la materia del pensum después de los cambios.
  String nombreFinal(MateriaPensum m) => carga.nombresPensum[m.clave] ?? m.nombre;

  void compararConPensum(MateriaCargada c, MateriaPensum m, String periodo) {
    final esperado = nombreFinal(m);
    if (normalizarNombre(c.nombre) != normalizarNombre(esperado)) {
      diferencias.add('$periodo · nombre: "${c.nombre}" en la universidad y '
          '"$esperado" en el pensum.');
    }
    final creditos = c.creditos;
    if (creditos != null && creditos != m.creditos) {
      diferencias.add('$periodo · $esperado: $creditos créditos en la '
          'universidad y ${m.creditos} en el pensum.');
    }
  }

  Semestre? semestreLlamado(String nombre) {
    for (final s in semestres) {
      if (s.nombre.trim() == nombre) return s;
    }
    return null;
  }

  List<Materia> materiasDe(Semestre? s) => s == null
      ? const []
      : [for (final m in materias) if (m.semestreId == s.id) m];

  /// La materia de [lista] que corresponde a [mp]: vinculada a ella o, si
  /// no está vinculada a ninguna, la que se sugiere por nombre.
  Materia? enLaApp(List<Materia> lista, MateriaPensum mp) {
    for (final m in lista) {
      if (m.materiaPensumId != null && m.materiaPensumId == mp.id) return m;
    }
    for (final m in lista) {
      if (m.materiaPensumId != null) continue;
      if (sugerirMateriaPensum(m.nombre, materiasPensum)?.clave == mp.clave) {
        return m;
      }
    }
    return null;
  }

  void validarNota(int nota, String donde) {
    final error = escala.errorNota(nota);
    if (error != null) errores.add('$donde: $error');
  }

  // Periodos cursados.
  final semestresNuevos = <String>[];
  final historicas = <MateriaHistorica>[];
  for (final p in carga.periodos) {
    final semestre = semestreLlamado(p.nombre);
    final enEse = materiasDe(semestre);
    var agrega = false;
    for (final c in p.materias) {
      final mp = buscar(c.clave, p.nombre);
      if (mp == null) continue;
      compararConPensum(c, mp, p.nombre);
      final nota = c.nota!;
      validarNota(nota, '${p.nombre} · ${c.nombre}');
      if (enLaApp(enEse, mp) != null) continue;
      agrega = true;
      historicas.add(MateriaHistorica(
        periodo: p.nombre,
        pensum: mp,
        nombre: nombreFinal(mp),
        creditos: c.creditos ?? mp.creditos,
        nota: nota,
        aprobada: escala.aprueba(nota),
      ));
    }
    if (semestre == null && agrega) semestresNuevos.add(p.nombre);
  }

  // Semestre actual.
  (Semestre, String)? renombrar;
  ({DateTime? inicio, DateTime? fin})? fechasActual;
  final cambios = <CambioMateria>[];
  final nuevas = <MateriaNueva>[];
  final nombreActual = carga.semestreActual;
  if (nombreActual != null) {
    var semestre = semestreLlamado(nombreActual);
    if (semestre == null) {
      for (final anterior in carga.nombresAnteriores) {
        semestre = semestreLlamado(anterior.trim());
        if (semestre != null) {
          renombrar = (semestre, nombreActual);
          break;
        }
      }
    }
    final inicio = carga.fechaInicioActual;
    final fin = carga.fechaFinActual;
    if ((inicio != null || fin != null) &&
        (semestre == null ||
            !_mismoDia(semestre.fechaInicio, inicio ?? semestre.fechaInicio) ||
            !_mismoDia(semestre.fechaFin, fin ?? semestre.fechaFin))) {
      fechasActual = (
        inicio: inicio ?? semestre?.fechaInicio,
        fin: fin ?? semestre?.fechaFin,
      );
    }
    final enEse = materiasDe(semestre);
    for (final c in carga.actuales) {
      final mp = buscar(c.clave, nombreActual);
      if (mp == null) continue;
      compararConPensum(c, mp, nombreActual);
      for (final n in c.evaluaciones) {
        validarNota(n.nota, '$nombreActual · ${c.nombre}');
      }
      final creditos = c.creditos ?? mp.creditos;
      final existente = enLaApp(enEse, mp);
      if (existente == null) {
        nuevas.add(MateriaNueva(
          pensum: mp,
          nombre: nombreFinal(mp),
          creditos: creditos,
          notas: c.evaluaciones,
          docente: c.docente ?? '',
          horario: c.horario ?? const [],
        ));
        continue;
      }
      final horarioAntes = [
        for (final b in bloques)
          if (b.materiaId == existente.id) b,
      ];
      final horario = c.horario;
      final tieneEvaluaciones =
          evaluaciones.any((e) => e.materiaId == existente.id);
      final cambio = CambioMateria(
        existente,
        pensum: mp,
        vincular: existente.materiaPensumId != mp.id,
        creditos: existente.creditos != creditos ? creditos : null,
        nombre: c.renombrar && existente.nombre != nombreFinal(mp)
            ? nombreFinal(mp)
            : null,
        notas: tieneEvaluaciones ? const [] : c.evaluaciones,
        docente: c.docente != null && c.docente != existente.docente.trim()
            ? c.docente
            : null,
        horario: horario != null && !_mismoHorario(horario, horarioAntes)
            ? horario
            : null,
        horarioAntes: horarioAntes,
      );
      if (cambio.vincular ||
          cambio.creditos != null ||
          cambio.nombre != null ||
          cambio.docente != null ||
          cambio.horario != null ||
          cambio.notas.isNotEmpty) {
        cambios.add(cambio);
      }
    }
    if (semestre == null &&
        (cambios.isNotEmpty || nuevas.isNotEmpty || fechasActual != null)) {
      semestresNuevos.add(nombreActual);
    }
  }

  return PlanCarga(
    errores: errores,
    diferencias: diferencias,
    pensum: pensum,
    renombrarSemestre: renombrar,
    semestreActual: nombreActual,
    semestresNuevos: semestresNuevos,
    historicas: historicas,
    cambios: cambios,
    nuevas: nuevas,
    fechasActual: fechasActual,
  );
}

/// Las clases del semestre actual como quedarían después de aplicar
/// [plan] (con `materiaId` 0 en las de materias nuevas), para revisar
/// choques antes de guardar.
List<BloqueHorario> horarioTrasCarga(
  PlanCarga plan,
  List<BloqueHorario> bloquesDelSemestre,
) {
  final reemplazadas = {
    for (final c in plan.cambios)
      if (c.horario != null) c.materia.id,
  };
  return [
    for (final b in bloquesDelSemestre)
      if (!reemplazadas.contains(b.materiaId)) b,
    for (final c in plan.cambios)
      if (c.horario case final h?)
        for (final b in h) b.copyWith(materiaId: c.materia.id),
    for (final n in plan.nuevas) ...n.horario,
  ];
}

/// Las materias como quedarían después de aplicar [plan], para mostrar el
/// promedio acumulado resultante. Las nuevas no tienen id.
List<Materia> materiasTrasCarga(PlanCarga plan, List<Materia> materias) {
  final porId = {for (final c in plan.cambios) c.materia.id: c};
  return [
    for (final m in materias)
      if (porId[m.id] case final c?)
        Materia(
          id: m.id,
          semestreId: m.semestreId,
          nombre: c.nombre ?? m.nombre,
          docente: m.docente,
          creditos: c.creditos ?? m.creditos,
          color: m.color,
          estado: m.estado,
          fechaCancelacion: m.fechaCancelacion,
          notaFinal: m.notaFinal,
          materiaPensumId: c.pensum.id,
        )
      else
        m,
    for (final h in plan.historicas)
      Materia(
        semestreId: -1,
        nombre: h.nombre,
        creditos: h.creditos,
        color: 0,
        estado: h.aprobada ? EstadoMateria.aprobada : EstadoMateria.reprobada,
        notaFinal: h.nota,
        materiaPensumId: h.pensum.id,
      ),
  ];
}

/// Promedio acumulado antes y después de aplicar [plan] (D-014).
({int? antes, int? despues}) promediosDeCarga(
  PlanCarga plan,
  List<Materia> materias,
  ConfiguracionEscala escala,
) =>
    (
      antes: promedioPonderado(materias, escala),
      despues: promedioPonderado(materiasTrasCarga(plan, materias), escala),
    );

// ------------------------------------------------- Materia cursada a mano

/// Errores (impiden guardar) y avisos (solo informan) de una materia
/// cursada que se agrega a mano.
typedef ValidacionCursada = ({List<String> errores, List<String> avisos});

/// Revisa una materia cursada antes de guardarla. Si viene del pensum
/// ([pensum]), el nombre y los créditos salen de ahí.
ValidacionCursada validarMateriaCursada({
  required String periodo,
  MateriaPensum? pensum,
  String nombre = '',
  int? creditos,
  required int? nota,
  required List<Materia> materias,
  required List<Semestre> semestres,
  required ConfiguracionEscala escala,
}) {
  final errores = <String>[];
  final avisos = <String>[];
  final nombrePeriodo = periodo.trim();
  if (nombrePeriodo.isEmpty) errores.add('Escribe el periodo, ej. 2025-1.');
  if (pensum == null) {
    if (nombre.trim().isEmpty) errores.add('Escribe el nombre de la materia.');
    if (creditos == null || creditos < 1 || creditos > creditosMaximos) {
      errores.add('Los créditos deben estar entre 1 y $creditosMaximos.');
    }
  }
  if (nota == null) {
    errores.add('Escribe la nota final.');
  } else {
    final error = escala.errorNota(nota);
    if (error != null) errores.add(error);
  }

  final nombres = {for (final s in semestres) s.id: s.nombre.trim()};
  final semestre =
      semestres.where((s) => s.nombre.trim() == nombrePeriodo).firstOrNull;
  if (semestre != null && semestre.activo) {
    avisos.add('$nombrePeriodo es el semestre activo: las materias en curso '
        'se agregan desde Materias.');
  }
  if (pensum != null) {
    for (final m in materias) {
      if (m.materiaPensumId != pensum.id) continue;
      final donde = nombres[m.semestreId] ?? '?';
      if (semestre != null && m.semestreId == semestre.id) {
        avisos.add('${pensum.nombre} ya está registrada en $donde.');
      } else if (m.estado == EstadoMateria.aprobada) {
        avisos.add('${pensum.nombre} ya está aprobada en $donde: sus '
            'créditos cuentan una sola vez en el avance.');
      }
    }
  }
  return (errores: errores, avisos: avisos);
}

/// La materia cerrada que se guarda: aprobada o reprobada según la escala.
/// El semestre lo pone la base de datos según el periodo.
Materia materiaCursada({
  MateriaPensum? pensum,
  String nombre = '',
  int? creditos,
  required int nota,
  required ConfiguracionEscala escala,
}) {
  return Materia(
    semestreId: 0,
    nombre: pensum?.nombre ?? nombre.trim(),
    creditos: pensum?.creditos ?? creditos ?? 0,
    color: 0,
    estado: escala.aprueba(nota)
        ? EstadoMateria.aprobada
        : EstadoMateria.reprobada,
    notaFinal: nota,
    materiaPensumId: pensum?.id,
  );
}
