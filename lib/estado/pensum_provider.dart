import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/avance.dart';
import 'providers.dart';

/// Estado del pensum, avance por ciclo y nivel académico (Fase 5). Es
/// derivado: combina el pensum activo, sus materias, todas las materias y
/// el semestre activo, y se recalcula solo cuando alguno cambia. null
/// mientras carga o si no hay pensum.
final avanceProvider = Provider<ResumenAvance?>((ref) {
  T? valor<T>(AsyncValue<T> v) => switch (v) {
        AsyncData(:final value) => value,
        _ => null,
      };
  final pensum = valor(ref.watch(pensumActivoProvider));
  if (pensum == null) return null;
  final materiasPensum = valor(ref.watch(materiasPensumProvider(pensum.id!)));
  final materias = valor(ref.watch(todasLasMateriasProvider));
  final semestres = valor(ref.watch(semestresProvider));
  if (materiasPensum == null || materias == null || semestres == null) {
    return null;
  }
  final activo = semestres.where((s) => s.activo).firstOrNull;
  return resumirAvance(
    pensum: pensum,
    materiasPensum: materiasPensum,
    materias: materias,
    semestreActivoId: activo?.id,
  );
});
