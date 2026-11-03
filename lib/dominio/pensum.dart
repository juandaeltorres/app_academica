import 'dart:convert';

import 'materia.dart' show creditosMaximos;

/// Formato de archivo de pensum que la app sabe leer (D-010).
const int formatoPensumSoportado = 1;

/// Tipo de una materia del pensum.
enum TipoMateriaPensum {
  obligatoria('Obligatoria'),
  electiva('Electiva'),
  optativa('Optativa'),
  propedeutica('Propedéutica');

  const TipoMateriaPensum(this.etiqueta);
  final String etiqueta;
}

/// Un ciclo del pensum (ej. Tecnología e Ingeniería en un propedéutico).
/// [incluye] dice qué ciclos cuentan para él: Ingeniería incluye Tecnología.
class CicloPensum {
  const CicloPensum({
    required this.id,
    required this.nombre,
    this.version = '',
    required this.creditosTotales,
    required this.incluye,
  });

  final String id;
  final String nombre;

  /// Versión del pensum de este ciclo (ej. "1" en la tecnología del ITM).
  final String version;
  final int creditosTotales;
  final List<String> incluye;

  Map<String, Object?> aJson() => {
        'id': id,
        'nombre': nombre,
        'pensum': version,
        'creditosTotales': creditosTotales,
        'incluye': incluye,
      };
}

/// Un pensum importado. Sus materias van aparte ([MateriaPensum]).
class Pensum {
  const Pensum({
    this.id,
    required this.institucion,
    required this.programa,
    required this.version,
    this.fecha,
    this.formatoVersion = formatoPensumSoportado,
    required this.ciclos,
    required this.areas,
    this.activo = false,
  });

  /// null mientras no se ha guardado.
  final int? id;
  final String institucion;
  final String programa;
  final String version;
  final String? fecha;
  final int formatoVersion;
  final List<CicloPensum> ciclos;

  /// id del área → nombre (ej. "CB" → "Ciencias Básicas").
  final Map<String, String> areas;
  final bool activo;

  CicloPensum? ciclo(String id) {
    for (final c in ciclos) {
      if (c.id == id) return c;
    }
    return null;
  }
}

/// Una materia de un pensum. Sin prerrequisitos ni correquisitos (D-029).
/// Su estado (aprobada, cursando, pendiente) no se guarda: se calcula.
class MateriaPensum {
  const MateriaPensum({
    this.id,
    this.pensumId,
    required this.clave,
    this.codigo,
    required this.nombre,
    this.nivel,
    required this.creditos,
    required this.area,
    required this.tipo,
    required this.ciclo,
    this.horasPresenciales,
    this.horasIndependientes,
    required this.orden,
  });

  /// null mientras no se ha guardado.
  final int? id;
  final int? pensumId;

  /// El id del JSON (ej. "calculo-integral"); no se repite en un pensum.
  final String clave;

  /// Código de la universidad; null si no se conoce.
  final String? codigo;
  final String nombre;

  /// null en las propedéuticas (se cuentan en el primer nivel de su ciclo).
  final int? nivel;
  final int creditos;
  final String area;
  final TipoMateriaPensum tipo;
  final String ciclo;

  /// Horas semanales (`tps` y `tis` en el JSON del ITM).
  final int? horasPresenciales;
  final int? horasIndependientes;

  /// Posición en el archivo, para listar igual que la malla.
  final int orden;

  /// Copia con los datos que se corrigen en el formulario (punto 4).
  /// [codigo] y [nivel] pueden quedar en null (sin código; propedéutica).
  MateriaPensum corregida({
    required String nombre,
    required String? codigo,
    required int creditos,
    required int? nivel,
  }) {
    final c = codigo?.trim();
    return MateriaPensum(
      id: id,
      pensumId: pensumId,
      clave: clave,
      codigo: c == null || c.isEmpty ? null : c,
      nombre: nombre.trim(),
      nivel: nivel,
      creditos: creditos,
      area: area,
      tipo: tipo,
      ciclo: ciclo,
      horasPresenciales: horasPresenciales,
      horasIndependientes: horasIndependientes,
      orden: orden,
    );
  }
}

/// [todas] con [editada] en el lugar de la que tiene su mismo id.
List<MateriaPensum> conMateriaCorregida(
  List<MateriaPensum> todas,
  MateriaPensum editada,
) =>
    [for (final m in todas) m.id == editada.id ? editada : m];

/// Errores (impiden guardar) y avisos (solo informan) al corregir una
/// materia del pensum.
typedef ValidacionMateriaPensum = ({List<String> errores, List<String> avisos});

/// Revisa una materia del pensum corregida a mano:
/// - errores: nombre vacío, créditos fuera de 1–$creditosMaximos, nivel
///   menor que 1, o un código que ya tiene otra materia del pensum;
/// - avisos: un ciclo que, con el cambio, deja de sumar su total.
ValidacionMateriaPensum validarMateriaPensum(
  MateriaPensum editada, {
  required List<MateriaPensum> todas,
  required List<CicloPensum> ciclos,
}) {
  final errores = <String>[];
  final avisos = <String>[];
  if (editada.nombre.trim().isEmpty) errores.add('El nombre es obligatorio.');
  if (editada.creditos < 1 || editada.creditos > creditosMaximos) {
    errores.add('Los créditos deben estar entre 1 y $creditosMaximos.');
  }
  final nivel = editada.nivel;
  if (nivel != null && nivel < 1) errores.add('El nivel debe ser 1 o mayor.');
  final codigo = editada.codigo?.trim().toUpperCase();
  if (codigo != null && codigo.isNotEmpty) {
    for (final m in todas) {
      if (m.id != editada.id && m.codigo?.trim().toUpperCase() == codigo) {
        errores.add('El código ${editada.codigo} ya es de ${m.nombre}.');
      }
    }
  }

  final antes = creditosPorCiclo(ciclos, todas);
  final despues = creditosPorCiclo(ciclos, conMateriaCorregida(todas, editada));
  for (final c in ciclos) {
    final suma = despues[c.id]!;
    if (suma != antes[c.id] && suma != c.creditosTotales) {
      avisos.add('${c.nombre} sumaría $suma créditos y su total es '
          '${c.creditosTotales}.');
    }
  }
  return (errores: errores, avisos: avisos);
}

/// Lo que sale de leer un archivo: el pensum y sus materias, sin guardar.
class PensumImportado {
  const PensumImportado(this.pensum, this.materias);

  final Pensum pensum;
  final List<MateriaPensum> materias;
}

/// El archivo no se puede importar. [errores] dice por qué, uno por línea.
class PensumInvalido implements Exception {
  const PensumInvalido(this.errores);

  final List<String> errores;

  @override
  String toString() => 'Pensum inválido:\n- ${errores.join('\n- ')}';
}

// ----------------------------------------------------- Ciclos y áreas (texto)

/// Los ciclos y las áreas se guardan en la base como texto JSON.
String ciclosAJson(List<CicloPensum> ciclos) =>
    jsonEncode([for (final c in ciclos) c.aJson()]);

List<CicloPensum> ciclosDesdeJson(String texto) {
  final lista = jsonDecode(texto) as List<dynamic>;
  return [
    for (final c in lista.cast<Map<String, dynamic>>())
      CicloPensum(
        id: c['id'] as String,
        nombre: c['nombre'] as String,
        version: (c['pensum'] as String?) ?? '',
        creditosTotales: c['creditosTotales'] as int,
        incluye: (c['incluye'] as List<dynamic>).cast<String>(),
      ),
  ];
}

String areasAJson(Map<String, String> areas) => jsonEncode(areas);

Map<String, String> areasDesdeJson(String texto) =>
    (jsonDecode(texto) as Map<String, dynamic>).cast<String, String>();

// ------------------------------------------------------------------- Créditos

/// Créditos de las materias que cuentan para cada ciclo (id → créditos).
/// Un ciclo cuenta las materias de los ciclos que incluye.
Map<String, int> creditosPorCiclo(
  List<CicloPensum> ciclos,
  Iterable<MateriaPensum> materias,
) {
  return {
    for (final c in ciclos)
      c.id: materias
          .where((m) => c.incluye.contains(m.ciclo))
          .fold(0, (suma, m) => suma + m.creditos),
  };
}

/// Créditos acumulados hasta cada nivel ($T_k$ de D-015), de menor a mayor.
/// Una materia sin nivel (propedéutica) se suma al primer nivel de su ciclo;
/// si su ciclo no tiene niveles, al último nivel.
List<({int nivel, int acumulado})> creditosAcumuladosPorNivel(
  Iterable<MateriaPensum> materias,
) {
  final primerNivelDeCiclo = <String, int>{};
  for (final m in materias) {
    final nivel = m.nivel;
    if (nivel == null) continue;
    final actual = primerNivelDeCiclo[m.ciclo];
    if (actual == null || nivel < actual) primerNivelDeCiclo[m.ciclo] = nivel;
  }
  final niveles = primerNivelDeCiclo.values;
  final ultimo = niveles.isEmpty ? 1 : niveles.reduce((a, b) => a > b ? a : b);

  final porNivel = <int, int>{};
  for (final m in materias) {
    final nivel = m.nivel ?? primerNivelDeCiclo[m.ciclo] ?? ultimo;
    porNivel[nivel] = (porNivel[nivel] ?? 0) + m.creditos;
  }
  final ordenados = porNivel.keys.toList()..sort();
  var acumulado = 0;
  return [
    for (final nivel in ordenados)
      (nivel: nivel, acumulado: acumulado += porNivel[nivel]!),
  ];
}

// -------------------------------------------------------------- Leer archivo

/// Lee y valida un pensum en formato JSON (D-010). Si algo falla, lanza
/// [PensumInvalido] con todos los errores encontrados.
///
/// Valida: `formatoVersion`, campos obligatorios, ids de materias, ciclos y
/// áreas sin repetir, referencias a ciclos y áreas que existan, créditos
/// mayores que 0, niveles desde 1 y que los créditos de cada ciclo sumen
/// sus `creditosTotales`. `prerrequisitos` y `correquisitos` se ignoran
/// (D-029).
PensumImportado leerPensumJson(String texto) {
  final Object? raiz;
  try {
    raiz = jsonDecode(texto);
  } on FormatException {
    throw const PensumInvalido(['El archivo no es un JSON válido.']);
  }
  if (raiz is! Map<String, dynamic>) {
    throw const PensumInvalido(['El archivo no tiene la forma de un pensum.']);
  }
  final Map<String, dynamic> datos = raiz;

  final formato = datos['formatoVersion'];
  if (formato == null) {
    throw const PensumInvalido(['Falta "formatoVersion".']);
  }
  if (formato != formatoPensumSoportado) {
    throw PensumInvalido([
      'El formato $formato no está soportado (la app lee el formato '
          '$formatoPensumSoportado).',
    ]);
  }

  final errores = <String>[];

  String? textoDe(Map<String, dynamic> m, String campo, String donde) {
    final v = m[campo];
    if (v is String && v.trim().isNotEmpty) return v.trim();
    errores.add('$donde: falta "$campo".');
    return null;
  }

  int? enteroDe(
    Map<String, dynamic> m,
    String campo,
    String donde, {
    required int minimo,
    bool opcional = false,
  }) {
    final v = m[campo];
    if (v == null && opcional) return null;
    if (v is int && v >= minimo) return v;
    errores.add('$donde: "$campo" debe ser un entero desde $minimo.');
    return null;
  }

  List<Map<String, dynamic>> listaDe(String campo) {
    final v = datos[campo];
    if (v is List && v.isNotEmpty && v.every((e) => e is Map<String, dynamic>)) {
      return v.cast<Map<String, dynamic>>();
    }
    errores.add('Falta la lista "$campo" o tiene elementos inválidos.');
    return const [];
  }

  // Datos del programa.
  final institucion = textoDe(datos, 'institucion', 'Pensum');
  final programa = textoDe(datos, 'programa', 'Pensum');
  final version = textoDe(datos, 'pensum', 'Pensum');
  final fecha = datos['fecha'] is String ? datos['fecha'] as String : null;

  // Áreas.
  final areas = <String, String>{};
  for (final a in listaDe('areas')) {
    final id = textoDe(a, 'id', 'Área');
    final nombre = textoDe(a, 'nombre', 'Área ${id ?? '?'}');
    if (id == null || nombre == null) continue;
    if (areas.containsKey(id)) {
      errores.add('El área "$id" está repetida.');
    } else {
      areas[id] = nombre;
    }
  }

  // Ciclos.
  final ciclos = <CicloPensum>[];
  for (final c in listaDe('ciclos')) {
    final id = textoDe(c, 'id', 'Ciclo');
    final donde = 'Ciclo ${id ?? '?'}';
    final nombre = textoDe(c, 'nombre', donde);
    final total = enteroDe(c, 'creditosTotales', donde, minimo: 1);
    final incluye = c['incluye'];
    final incluyeValido =
        incluye is List && incluye.isNotEmpty && incluye.every((e) => e is String);
    if (!incluyeValido) errores.add('$donde: "incluye" debe ser una lista de ciclos.');
    if (id == null || nombre == null || total == null || !incluyeValido) continue;
    if (ciclos.any((x) => x.id == id)) {
      errores.add('El ciclo "$id" está repetido.');
      continue;
    }
    ciclos.add(CicloPensum(
      id: id,
      nombre: nombre,
      version: c['pensum'] is String ? c['pensum'] as String : '',
      creditosTotales: total,
      incluye: incluye.cast<String>(),
    ));
  }
  final idsCiclos = {for (final c in ciclos) c.id};
  for (final c in ciclos) {
    for (final otro in c.incluye) {
      if (!idsCiclos.contains(otro)) {
        errores.add('Ciclo ${c.id}: incluye el ciclo "$otro", que no existe.');
      }
    }
  }

  // Materias.
  final materias = <MateriaPensum>[];
  final claves = <String>{};
  final listaMaterias = listaDe('materias');
  for (var i = 0; i < listaMaterias.length; i++) {
    final m = listaMaterias[i];
    final clave = textoDe(m, 'id', 'Materia ${i + 1}');
    final donde = 'Materia "${clave ?? i + 1}"';
    final nombre = textoDe(m, 'nombre', donde);
    final creditos = enteroDe(m, 'creditos', donde, minimo: 1);
    final nivel = enteroDe(m, 'nivel', donde, minimo: 1, opcional: true);
    final area = textoDe(m, 'area', donde);
    final ciclo = textoDe(m, 'ciclo', donde);

    TipoMateriaPensum? tipo;
    for (final t in TipoMateriaPensum.values) {
      if (t.name == m['tipo']) tipo = t;
    }
    if (tipo == null) {
      errores.add('$donde: el tipo "${m['tipo']}" no existe '
          '(obligatoria, electiva, optativa o propedeutica).');
    }
    if (area != null && !areas.containsKey(area)) {
      errores.add('$donde: el área "$area" no existe.');
    }
    if (ciclo != null && !idsCiclos.contains(ciclo)) {
      errores.add('$donde: el ciclo "$ciclo" no existe.');
    }
    if (clave != null && !claves.add(clave)) {
      errores.add('La materia "$clave" está repetida.');
    }

    final codigo = m['codigo'];
    final horas = m['horas'];
    if (clave == null ||
        nombre == null ||
        creditos == null ||
        area == null ||
        ciclo == null ||
        tipo == null) {
      continue;
    }
    materias.add(MateriaPensum(
      clave: clave,
      codigo: codigo is String && codigo.trim().isNotEmpty ? codigo.trim() : null,
      nombre: nombre,
      nivel: nivel,
      creditos: creditos,
      area: area,
      tipo: tipo,
      ciclo: ciclo,
      horasPresenciales: horas is Map && horas['tps'] is int ? horas['tps'] as int : null,
      horasIndependientes: horas is Map && horas['tis'] is int ? horas['tis'] as int : null,
      orden: i,
    ));
  }

  // Créditos de cada ciclo (solo si lo demás está bien, para no confundir).
  if (errores.isEmpty) {
    final sumas = creditosPorCiclo(ciclos, materias);
    for (final c in ciclos) {
      final suma = sumas[c.id]!;
      if (suma != c.creditosTotales) {
        errores.add('El ciclo ${c.id} suma $suma créditos y debería sumar '
            '${c.creditosTotales}.');
      }
    }
  }

  if (errores.isNotEmpty) throw PensumInvalido(errores);
  return PensumImportado(
    Pensum(
      institucion: institucion!,
      programa: programa!,
      version: version!,
      fecha: fecha,
      ciclos: ciclos,
      areas: areas,
    ),
    materias,
  );
}
