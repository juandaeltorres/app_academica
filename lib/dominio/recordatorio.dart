import 'bloque_horario.dart';

/// Qué avisos usa una tarea o una evaluación con fecha (D-026).
enum ModoAvisos {
  /// Los recordatorios de Configuración.
  global('Configuración global'),

  /// Solo los suyos; reemplazan a los globales (no se suman).
  propios('Propios'),

  /// Ninguno.
  ninguno('Sin avisos');

  const ModoAvisos(this.etiqueta);
  final String etiqueta;
}

/// Las dos formas de decir cuándo sale un aviso.
enum ClaseRecordatorio {
  /// [Recordatorio.cantidad] minutos antes de la hora del evento.
  /// Si el evento no tiene hora, este aviso no sale.
  antesDeLaHora,

  /// [Recordatorio.cantidad] días antes (0 = el mismo día), a la hora
  /// [Recordatorio.hora]. Sale aunque el evento no tenga hora.
  diasAntesALaHora,
}

/// Máximo de recordatorios en una lista (la global o la de un evento).
/// Cada uno se multiplica por cada evento con fecha, y Android limita las
/// alarmas programadas por app.
const int maxRecordatorios = 5;

/// Hasta 7 días antes en la clase "antes de la hora".
const int maxMinutosAntes = 7 * minutosPorDia;

/// Hasta 30 días antes en la clase "días antes, a una hora".
const int maxDiasAntes = 30;

enum ErrorRecordatorio {
  cantidadFueraDeRango('La anticipación está fuera del rango permitido.'),
  horaFaltante('Elige la hora del aviso.'),
  horaFueraDeRango('La hora debe estar entre 0:00 y 23:59.');

  const ErrorRecordatorio(this.mensaje);
  final String mensaje;
}

/// Un aviso. Sin [tareaId] ni [evaluacionId] es global; con uno de los dos
/// es propio de esa tarea o evaluación (nunca los dos).
class Recordatorio {
  const Recordatorio({
    this.id,
    this.tareaId,
    this.evaluacionId,
    required this.clase,
    required this.cantidad,
    this.hora,
  });

  /// "N minutos antes de la hora".
  const Recordatorio.antes(int minutos, {int? tareaId, int? evaluacionId})
      : this(
          clase: ClaseRecordatorio.antesDeLaHora,
          cantidad: minutos,
          tareaId: tareaId,
          evaluacionId: evaluacionId,
        );

  /// "N días antes a la hora H" (minutos desde medianoche).
  const Recordatorio.diasAntes(int dias, int hora,
      {int? tareaId, int? evaluacionId})
      : this(
          clase: ClaseRecordatorio.diasAntesALaHora,
          cantidad: dias,
          hora: hora,
          tareaId: tareaId,
          evaluacionId: evaluacionId,
        );

  /// null mientras no se ha guardado.
  final int? id;
  final int? tareaId;
  final int? evaluacionId;
  final ClaseRecordatorio clase;

  /// Minutos antes ([ClaseRecordatorio.antesDeLaHora]) o días antes
  /// ([ClaseRecordatorio.diasAntesALaHora]).
  final int cantidad;

  /// Minutos desde medianoche; solo en [ClaseRecordatorio.diasAntesALaHora].
  final int? hora;

  bool get esGlobal => tareaId == null && evaluacionId == null;

  /// Copia sin id para otro dueño (al pasar un evento a "Propios").
  Recordatorio copiaPara({int? tareaId, int? evaluacionId}) => Recordatorio(
        tareaId: tareaId,
        evaluacionId: evaluacionId,
        clase: clase,
        cantidad: cantidad,
        hora: hora,
      );

  Set<ErrorRecordatorio> validar() {
    final errores = <ErrorRecordatorio>{};
    switch (clase) {
      case ClaseRecordatorio.antesDeLaHora:
        if (cantidad < 0 || cantidad > maxMinutosAntes) {
          errores.add(ErrorRecordatorio.cantidadFueraDeRango);
        }
      case ClaseRecordatorio.diasAntesALaHora:
        if (cantidad < 0 || cantidad > maxDiasAntes) {
          errores.add(ErrorRecordatorio.cantidadFueraDeRango);
        }
        final h = hora;
        if (h == null) {
          errores.add(ErrorRecordatorio.horaFaltante);
        } else if (h < 0 || h >= minutosPorDia) {
          errores.add(ErrorRecordatorio.horaFueraDeRango);
        }
    }
    return errores;
  }

  bool get esValido => validar().isEmpty;

  /// "1 hora antes", "30 min antes", "1 día antes a las 19:00",
  /// "El mismo día a las 6:00".
  String get descripcion => switch (clase) {
        ClaseRecordatorio.antesDeLaHora => cantidad == 0
            ? 'A la hora del evento'
            : '${_duracion(cantidad)} antes',
        ClaseRecordatorio.diasAntesALaHora => cantidad == 0
            ? 'El mismo día a las ${formatearHora(hora ?? 0)}'
            : '${_plural(cantidad, 'día', 'días')} antes '
                'a las ${formatearHora(hora ?? 0)}',
      };

  @override
  bool operator ==(Object other) =>
      other is Recordatorio &&
      other.id == id &&
      other.tareaId == tareaId &&
      other.evaluacionId == evaluacionId &&
      other.clase == clase &&
      other.cantidad == cantidad &&
      other.hora == hora;

  @override
  int get hashCode =>
      Object.hash(id, tareaId, evaluacionId, clase, cantidad, hora);
}

/// Los dos globales con que arranca la app: el día anterior a las 19:00
/// y una hora antes.
const List<Recordatorio> recordatoriosPorDefecto = [
  Recordatorio.diasAntes(1, 19 * 60),
  Recordatorio.antes(60),
];

/// ¿Se puede agregar otro a una lista que ya tiene [cuantos]?
bool puedeAgregarRecordatorio(int cuantos) => cuantos < maxRecordatorios;

/// Los recordatorios que le tocan a un evento según su modo.
List<Recordatorio> recordatoriosEfectivos(
  ModoAvisos modo, {
  required List<Recordatorio> globales,
  required List<Recordatorio> propios,
}) =>
    switch (modo) {
      ModoAvisos.global => globales,
      ModoAvisos.propios => propios,
      ModoAvisos.ninguno => const [],
    };

/// 30 → "30 min", 60 → "1 hora", 90 → "90 min", 2880 → "2 días".
String _duracion(int minutos) {
  if (minutos % minutosPorDia == 0) {
    return _plural(minutos ~/ minutosPorDia, 'día', 'días');
  }
  if (minutos % 60 == 0) return _plural(minutos ~/ 60, 'hora', 'horas');
  return '$minutos min';
}

String _plural(int n, String uno, String varios) =>
    '$n ${n == 1 ? uno : varios}';
