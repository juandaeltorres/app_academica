import 'materia.dart';
import 'pensum.dart';

/// Estado de una materia del pensum, calculado a partir de sus intentos
/// (D-014). Sin "disponible": no hay prerrequisitos (D-029).
enum EstadoPensum {
  aprobada('Aprobada'),
  cursando('Cursando'),
  pendiente('Pendiente');

  const EstadoPensum(this.etiqueta);
  final String etiqueta;
}

/// Estado de cada materia del pensum (id → estado), en este orden:
/// - aprobada: algún intento aprobado;
/// - cursando: algún intento en curso en el semestre activo (o en
///   cualquiera, si no se da [semestreActivoId]);
/// - pendiente: lo demás (también si solo tiene reprobadas o canceladas).
Map<int, EstadoPensum> estadosDelPensum(
  Iterable<MateriaPensum> pensum,
  Iterable<Materia> materias, {
  int? semestreActivoId,
}) {
  final aprobadas = <int>{};
  final cursando = <int>{};
  for (final m in materias) {
    final mp = m.materiaPensumId;
    if (mp == null) continue;
    if (m.estado == EstadoMateria.aprobada) aprobadas.add(mp);
    if (_cuentaEnCurso(m, semestreActivoId)) cursando.add(mp);
  }
  final estados = <int, EstadoPensum>{};
  for (final mp in pensum) {
    final id = mp.id;
    if (id == null) continue;
    estados[id] = aprobadas.contains(id)
        ? EstadoPensum.aprobada
        : cursando.contains(id)
            ? EstadoPensum.cursando
            : EstadoPensum.pendiente;
  }
  return estados;
}

bool _cuentaEnCurso(Materia m, int? semestreActivoId) =>
    m.estado == EstadoMateria.enCurso &&
    (semestreActivoId == null || m.semestreId == semestreActivoId);

/// La mejor nota final aprobada de cada materia del pensum (id → nota).
Map<int, int> notasAprobadas(Iterable<Materia> materias) {
  final notas = <int, int>{};
  for (final m in materias) {
    final mp = m.materiaPensumId;
    final nota = m.notaFinal;
    if (mp == null || nota == null || m.estado != EstadoMateria.aprobada) {
      continue;
    }
    final antes = notas[mp];
    if (antes == null || nota > antes) notas[mp] = nota;
  }
  return notas;
}

/// Avance de un ciclo: créditos aprobados y en curso de las materias del
/// pensum que cuentan para él (cada materia una vez).
class AvanceCiclo {
  const AvanceCiclo({
    required this.ciclo,
    required this.aprobados,
    required this.enCurso,
  });

  final CicloPensum ciclo;
  final int aprobados;
  final int enCurso;

  int get total => ciclo.creditosTotales;
  bool get completo => aprobados >= total;

  /// Décimas de porcentaje, redondeadas con mitad hacia arriba
  /// (29 de 92 → 315, es decir 31.5 %).
  int get decimasPorcentaje =>
      total == 0 ? 0 : (aprobados * 2000 + total) ~/ (2 * total);

  /// "31.5 %"
  String get porcentaje =>
      '${decimasPorcentaje ~/ 10}.${decimasPorcentaje % 10} %';
}

/// Avance de cada ciclo del pensum (D-010): aprobados sobre el total del
/// ciclo, y aparte lo que está en curso.
List<AvanceCiclo> avancePorCiclo(
  List<CicloPensum> ciclos,
  Iterable<MateriaPensum> pensum,
  Map<int, EstadoPensum> estados,
) {
  return [
    for (final c in ciclos)
      AvanceCiclo(
        ciclo: c,
        aprobados: _suma(pensum, estados, c, EstadoPensum.aprobada),
        enCurso: _suma(pensum, estados, c, EstadoPensum.cursando),
      ),
  ];
}

int _suma(
  Iterable<MateriaPensum> pensum,
  Map<int, EstadoPensum> estados,
  CicloPensum ciclo,
  EstadoPensum estado,
) =>
    pensum
        .where((m) => ciclo.incluye.contains(m.ciclo) && estados[m.id] == estado)
        .fold(0, (s, m) => s + m.creditos);

/// El ciclo que se está cursando: el primero sin completar; si todos están
/// completos, el último. null si no hay ciclos.
AvanceCiclo? cicloActual(List<AvanceCiclo> ciclos) {
  for (final c in ciclos) {
    if (!c.completo) return c;
  }
  return ciclos.isEmpty ? null : ciclos.last;
}

/// Créditos que cuentan para el nivel (D-015).
typedef CreditosNivel = ({int aprobados, int enCurso});

/// - Aprobados: una vez por materia del pensum (la repetición aprobada no
///   duplica); las de fuera del pensum suman todas.
/// - En curso: las del semestre activo (o de cualquiera, si no se da), sin
///   las que ya están aprobadas y sin repetir una materia del pensum.
/// - Reprobadas y canceladas no suman.
CreditosNivel creditosParaNivel(
  Iterable<Materia> materias, {
  int? semestreActivoId,
}) {
  var aprobados = 0;
  final pensumAprobado = <int>{};
  for (final m in materias) {
    if (m.estado != EstadoMateria.aprobada) continue;
    final mp = m.materiaPensumId;
    if (mp != null && !pensumAprobado.add(mp)) continue;
    aprobados += m.creditos;
  }
  var enCurso = 0;
  final pensumEnCurso = <int>{};
  for (final m in materias) {
    if (!_cuentaEnCurso(m, semestreActivoId)) continue;
    final mp = m.materiaPensumId;
    if (mp != null &&
        (pensumAprobado.contains(mp) || !pensumEnCurso.add(mp))) {
      continue;
    }
    enCurso += m.creditos;
  }
  return (aprobados: aprobados, enCurso: enCurso);
}

/// Nivel académico (D-015): con C créditos, el menor nivel k con
/// C ≤ Tₖ. Si C pasa del último umbral, el último nivel; sin umbrales, 1.
int nivelAcademico(List<({int nivel, int acumulado})> umbrales, int creditos) {
  for (final t in umbrales) {
    if (creditos <= t.acumulado) return t.nivel;
  }
  return umbrales.isEmpty ? 1 : umbrales.last.nivel;
}

/// Todo lo que muestran la pantalla Pensum y la tarjeta de Hoy.
class ResumenAvance {
  const ResumenAvance({
    required this.pensum,
    required this.materias,
    required this.estados,
    required this.notas,
    required this.ciclos,
    required this.creditos,
    required this.umbrales,
    required this.nivel,
    required this.fueraDelPensum,
  });

  final Pensum pensum;
  final List<MateriaPensum> materias;
  final Map<int, EstadoPensum> estados;
  final Map<int, int> notas;
  final List<AvanceCiclo> ciclos;
  final CreditosNivel creditos;
  final List<({int nivel, int acumulado})> umbrales;
  final int nivel;

  /// Materias aprobadas o en curso que no están vinculadas al pensum.
  final List<Materia> fueraDelPensum;

  int get creditosNivel => creditos.aprobados + creditos.enCurso;

  /// Tₖ del nivel actual.
  int get umbralDelNivel => umbrales
      .firstWhere((t) => t.nivel == nivel,
          orElse: () => (nivel: nivel, acumulado: 0))
      .acumulado;

  AvanceCiclo? get actual => cicloActual(ciclos);
}

ResumenAvance resumirAvance({
  required Pensum pensum,
  required List<MateriaPensum> materiasPensum,
  required List<Materia> materias,
  int? semestreActivoId,
}) {
  final estados = estadosDelPensum(materiasPensum, materias,
      semestreActivoId: semestreActivoId);
  final creditos =
      creditosParaNivel(materias, semestreActivoId: semestreActivoId);
  final umbrales = creditosAcumuladosPorNivel(materiasPensum);
  return ResumenAvance(
    pensum: pensum,
    materias: materiasPensum,
    estados: estados,
    notas: notasAprobadas(materias),
    ciclos: avancePorCiclo(pensum.ciclos, materiasPensum, estados),
    creditos: creditos,
    umbrales: umbrales,
    nivel: nivelAcademico(umbrales, creditos.aprobados + creditos.enCurso),
    fueraDelPensum: [
      for (final m in materias)
        if (m.materiaPensumId == null &&
            (m.estado == EstadoMateria.aprobada ||
                _cuentaEnCurso(m, semestreActivoId)))
          m,
    ],
  );
}
