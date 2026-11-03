/// Textos del encabezado y de la sección "Ver avance" de Hoy.
/// Funciones puras, sin Flutter.
library;

/// Nombre de la carrera que se muestra como título de Hoy:
/// - el del ciclo que se está cursando (`cicloActual` del avance, D-032);
/// - si no hay pensum cargado, el programa del perfil;
/// - si tampoco hay, null (no se muestra).
/// Los textos vacíos o con solo espacios cuentan como ausentes.
String? nombreCarrera({String? cicloActual, String? programaPerfil}) {
  for (final candidato in [cicloActual, programaPerfil]) {
    final t = candidato?.trim() ?? '';
    if (t.isNotEmpty) return t;
  }
  return null;
}

/// Línea de la sección de avance cerrada: "Nivel 3 · Promedio 4.1".
/// Sin pensum no hay nivel; sin materias cerradas no hay promedio.
/// [promedio] llega ya formateado con la escala.
String resumenAvanceCorto({int? nivel, String? promedio}) {
  final partes = [
    if (nivel != null) 'Nivel $nivel',
    if (promedio != null && promedio.trim().isNotEmpty)
      'Promedio ${promedio.trim()}',
  ];
  return partes.isEmpty ? 'Aún no hay avance para mostrar' : partes.join(' · ');
}
