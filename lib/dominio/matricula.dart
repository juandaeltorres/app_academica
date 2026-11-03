import 'avance.dart';
import 'bloque_horario.dart';
import 'horario.dart';
import 'materia.dart';
import 'pensum.dart';
import 'semestre.dart';

/// Matrícula con el flujo "Nuevo semestre" (D-013 con el ajuste de D-029):
/// periodo → materias del pensum (pendientes y reprobadas) → fuera del
/// pensum → horario → resumen.

final _periodo = RegExp(r'^(\d{4})\s*-\s*([12])$');

/// El periodo siguiente al más reciente de [nombres] ("2026-2" → "2027-1",
/// "2026-1" → "2026-2"; acepta "2026 - 2"). Si ninguno tiene esa forma,
/// el periodo de [hoy] (enero–junio: 1; julio–diciembre: 2).
String siguientePeriodo(Iterable<String> nombres, {required DateTime hoy}) {
  (int, int)? ultimo;
  for (final n in nombres) {
    final m = _periodo.firstMatch(n.trim());
    if (m == null) continue;
    final p = (int.parse(m.group(1)!), int.parse(m.group(2)!));
    if (ultimo == null ||
        p.$1 > ultimo.$1 ||
        (p.$1 == ultimo.$1 && p.$2 > ultimo.$2)) {
      ultimo = p;
    }
  }
  if (ultimo == null) return '${hoy.year}-${hoy.month <= 6 ? 1 : 2}';
  return ultimo.$2 == 1 ? '${ultimo.$1}-2' : '${ultimo.$1 + 1}-1';
}

/// Error del nombre del periodo, o null si sirve. "2026-2" y "2026 - 2"
/// se consideran el mismo.
String? errorPeriodo(String nombre, Iterable<String> existentes) {
  String clave(String s) => s.replaceAll(RegExp(r'\s+'), '').toLowerCase();
  final n = nombre.trim();
  if (n.isEmpty) return 'Escribe el nombre del periodo, ej. 2027-1.';
  for (final e in existentes) {
    if (clave(e) == clave(n)) return 'Ya existe el semestre ${e.trim()}.';
  }
  return null;
}

/// Una materia del pensum que se puede matricular.
class OpcionMatricula {
  const OpcionMatricula(this.materia, {this.repetir = false});

  final MateriaPensum materia;

  /// Ya se cursó y se reprobó: se ofrece "para repetir".
  final bool repetir;
}

/// Lo que se ofrece en el paso 2: todas las materias del pensum pendientes
/// (D-029: sin prerrequisitos ni advertencias). Primero las reprobadas
/// para repetir y después las demás, en el orden de la malla.
List<OpcionMatricula> opcionesMatricula(
  List<MateriaPensum> pensum,
  List<Materia> materias,
  Map<int, EstadoPensum> estados,
) {
  final reprobadas = {
    for (final m in materias)
      if (m.estado == EstadoMateria.reprobada && m.materiaPensumId != null)
        m.materiaPensumId!,
  };
  final pendientes = [
    for (final m in pensum)
      if (estados[m.id] == EstadoPensum.pendiente) m,
  ]..sort((a, b) => a.orden.compareTo(b.orden));
  return [
    for (final m in pendientes)
      if (reprobadas.contains(m.id)) OpcionMatricula(m, repetir: true),
    for (final m in pendientes)
      if (!reprobadas.contains(m.id)) OpcionMatricula(m),
  ];
}

/// Una materia que se va a matricular: del pensum ([pensum]) o fuera de él.
class MateriaMatricula {
  const MateriaMatricula({
    this.pensum,
    required this.nombre,
    required this.creditos,
    this.docente = '',
    this.clases = const [],
  });

  factory MateriaMatricula.delPensum(MateriaPensum m) =>
      MateriaMatricula(pensum: m, nombre: m.nombre, creditos: m.creditos);

  final MateriaPensum? pensum;
  final String nombre;
  final int creditos;
  final String docente;

  /// Clases con `materiaId` 0; se asignan al guardar.
  final List<BloqueHorario> clases;

  MateriaMatricula conDocenteYClases(String docente, List<BloqueHorario> clases) =>
      MateriaMatricula(
        pensum: pensum,
        nombre: nombre,
        creditos: creditos,
        docente: docente.trim(),
        clases: clases,
      );
}

/// Error de una materia fuera del pensum, o null si sirve.
String? errorMateriaFuera(String nombre, int? creditos) {
  if (nombre.trim().isEmpty) return 'Escribe el nombre de la materia.';
  if (creditos == null || creditos < 1 || creditos > creditosMaximos) {
    return 'Los créditos deben estar entre 1 y $creditosMaximos.';
  }
  return null;
}

/// Choques entre las clases de las materias que se matriculan (D-021: solo
/// avisan), cada par una vez: "Física (Mar 18:00 – 20:00) y Cálculo (Mar
/// 19:00 – 21:00)". Una materia también puede chocar consigo misma.
List<String> choquesMatricula(List<MateriaMatricula> elegidas) {
  final bloques = [
    for (var i = 0; i < elegidas.length; i++)
      for (final c in elegidas[i].clases) c.copyWith(materiaId: i),
  ];
  String describir(BloqueHorario b) =>
      '${elegidas[b.materiaId].nombre} (${nombreDiaCorto(b.dia)} ${b.rango})';
  return [
    for (final c in choques(bloques)) '${describir(c.a)} y ${describir(c.b)}',
  ];
}

/// Lo que muestra el resumen (y la barra de abajo de cada paso).
class ResumenMatricula {
  const ResumenMatricula({
    required this.creditos,
    required this.nivelAntes,
    required this.nivel,
    required this.creditosNivel,
    required this.avisos,
  });

  /// Créditos matriculados en el semestre nuevo.
  final int creditos;
  final int nivelAntes;

  /// Nivel resultante (D-015) con el semestre nuevo como activo.
  final int nivel;
  final CreditosNivel creditosNivel;
  final List<String> avisos;
}

/// Créditos, nivel resultante y avisos de la matrícula.
///
/// Si el semestre nuevo queda activo, sus materias cuentan como en curso y
/// las que sigan en curso en otro semestre dejan de contar (por eso se
/// avisa). Si no queda activo, el nivel no cambia.
ResumenMatricula resumenMatricula({
  required List<MateriaMatricula> elegidas,
  required List<Materia> materias,
  required List<MateriaPensum> pensum,
  required List<Semestre> semestres,
  required bool activo,
}) {
  final umbrales = creditosAcumuladosPorNivel(pensum);
  final actual = semestres.where((s) => s.activo).firstOrNull;
  final antes = creditosParaNivel(materias, semestreActivoId: actual?.id);
  final nivelAntes = nivelAcademico(umbrales, antes.aprobados + antes.enCurso);
  final creditos = elegidas.fold(0, (s, m) => s + m.creditos);

  // El semestre nuevo aún no tiene id: se simula con -1.
  const idNuevo = -1;
  final despues = activo
      ? creditosParaNivel([
          ...materias,
          for (final e in elegidas)
            Materia(
              semestreId: idNuevo,
              nombre: e.nombre,
              creditos: e.creditos,
              color: 0,
              materiaPensumId: e.pensum?.id,
            ),
        ], semestreActivoId: idNuevo)
      : antes;

  final avisos = <String>[
    if (elegidas.isEmpty)
      'No elegiste materias: el semestre quedará vacío. Puedes agregarlas '
          'después desde Materias.',
    if (!activo)
      'El semestre no quedará activo: sus materias no aparecen en Hoy, '
          'Horario ni en el nivel hasta que lo actives.',
  ];
  for (final c in choquesMatricula(elegidas)) {
    avisos.add('Choque de horario: $c.');
  }
  if (activo && actual != null) {
    final enCurso = materias
        .where((m) =>
            m.semestreId == actual.id && m.estado == EstadoMateria.enCurso)
        .length;
    if (enCurso > 0) {
      avisos.add('${actual.nombre} aún tiene $enCurso '
          '${enCurso == 1 ? 'materia' : 'materias'} en curso: ciérralas con '
          'su nota final para que cuenten como aprobadas.');
    }
  }

  return ResumenMatricula(
    creditos: creditos,
    nivelAntes: nivelAntes,
    nivel: nivelAcademico(umbrales, despues.aprobados + despues.enCurso),
    creditosNivel: despues,
    avisos: avisos,
  );
}
