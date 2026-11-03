import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Si la sección "Ver avance" de Hoy está abierta. Vive solo en memoria:
/// se conserva al cambiar de pestaña y vuelve a cerrada al abrir la app.
class AvanceAbierto extends Notifier<bool> {
  @override
  bool build() => false;

  void alternar() => state = !state;
}

final avanceAbiertoProvider =
    NotifierProvider<AvanceAbierto, bool>(AvanceAbierto.new);
