import 'bloque_horario.dart';
import 'recordatorio.dart';

enum TipoTarea {
  tarea('Tarea'),
  entrega('Entrega'),
  quiz('Quiz'),
  otro('Otro');

  const TipoTarea(this.etiqueta);
  final String etiqueta;
}

enum EstadoTarea {
  pendiente('Pendiente'),
  hecha('Hecha');

  const EstadoTarea(this.etiqueta);
  final String etiqueta;
}

enum ErrorTarea {
  tituloVacio('El título es obligatorio.'),
  horaFueraDeRango('La hora debe estar entre 0:00 y 23:59.');

  const ErrorTarea(this.mensaje);
  final String mensaje;
}

/// "2026-11-03 15:40" → "2026-11-03 00:00". La fecha de una tarea o
/// evaluación se guarda solo como día; la hora va aparte, en minutos.
DateTime soloDia(DateTime f) => DateTime(f.year, f.month, f.day);

/// Una tarea, entrega, quiz u otro evento propio. Las evaluaciones con
/// fecha no se guardan aquí: la Agenda las lee de la Evaluacion (D-025).
class TareaEvento {
  const TareaEvento({
    this.id,
    this.materiaId,
    required this.titulo,
    this.descripcion = '',
    required this.fecha,
    this.hora,
    this.tipo = TipoTarea.tarea,
    this.estado = EstadoTarea.pendiente,
    this.avisos = ModoAvisos.global,
  });

  /// null mientras no se ha guardado.
  final int? id;

  /// null = tarea sin materia (siempre aparece).
  final int? materiaId;
  final String titulo;
  final String descripcion;

  /// Solo el día (la hora del DateTime no se usa).
  final DateTime fecha;

  /// Minutos desde medianoche; null = sin hora.
  final int? hora;
  final TipoTarea tipo;
  final EstadoTarea estado;

  /// Se cambia con `fijarModoAvisos` de la base de datos, que además
  /// copia o borra los recordatorios propios.
  final ModoAvisos avisos;

  bool get hecha => estado == EstadoTarea.hecha;

  /// Fecha y hora juntas; sin hora, el inicio del día.
  DateTime get momento {
    final d = soloDia(fecha);
    final h = hora;
    return h == null ? d : d.add(Duration(minutes: h));
  }

  Set<ErrorTarea> validar() {
    final errores = <ErrorTarea>{};
    if (titulo.trim().isEmpty) errores.add(ErrorTarea.tituloVacio);
    final h = hora;
    if (h != null && (h < 0 || h >= minutosPorDia)) {
      errores.add(ErrorTarea.horaFueraDeRango);
    }
    return errores;
  }

  bool get esValida => validar().isEmpty;

  @override
  bool operator ==(Object other) =>
      other is TareaEvento &&
      other.id == id &&
      other.materiaId == materiaId &&
      other.titulo == titulo &&
      other.descripcion == descripcion &&
      other.fecha == fecha &&
      other.hora == hora &&
      other.tipo == tipo &&
      other.estado == estado &&
      other.avisos == avisos;

  @override
  int get hashCode => Object.hash(id, materiaId, titulo, descripcion, fecha,
      hora, tipo, estado, avisos);
}
