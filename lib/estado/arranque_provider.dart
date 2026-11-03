import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../dominio/arranque.dart';
import '../servicios/notificaciones.dart';
import 'avisos_provider.dart';
import 'providers.dart';

/// Todo lo que se prepara al abrir la app (pantalla de carga). Mientras
/// carga se ve la pantalla de carga; con datos, Inicio; con
/// [ArranqueFallido], el mensaje y "Reintentar" (que invalida este provider
/// y la base). Sin reintentos automáticos de Riverpod: reintenta el usuario.
final arranqueProvider = FutureProvider<ResultadoArranque>(
  (ref) async {
    final notificaciones = ref.read(notificacionesProvider);
    final resultado = await arrancar(
      PasosArranque(
        formatoFechas: () => initializeDateFormatting('es'),
        notificaciones: notificaciones.inicializar,
        baseDatos: () async {
          // Fuerza la apertura de la base y sus migraciones.
          await ref.read(baseDatosProvider).customSelect('SELECT 1').get();
        },
        // El mismo provider que observa Configuración: si falla, allá se
        // ve el error del pensum.
        pensum: () {
          ref.listen(importarPensumInicialProvider, (_, _) {});
          return ref.read(importarPensumInicialProvider.future);
        },
        avisos: () async {
          // Escuchar (no solo leer) mantiene activos los streams de la base
          // mientras se espera su primer valor.
          ref
            ..listen(tareasProvider, (_, _) {})
            ..listen(todasLasEvaluacionesProvider, (_, _) {})
            ..listen(todasLasMateriasProvider, (_, _) {})
            ..listen(todosLosRecordatoriosProvider, (_, _) {});
          await Future.wait([
            ref.read(tareasProvider.future),
            ref.read(todasLasEvaluacionesProvider.future),
            ref.read(todasLasMateriasProvider.future),
            ref.read(todosLosRecordatoriosProvider.future),
          ]);
          final plan = ref.read(planAvisosProvider);
          if (plan != null) await notificaciones.reprogramar(plan);
        },
        alOmitir: (paso, error) =>
            debugPrint('Arranque sin ${paso.name}: $error'),
      ),
    );
    // Si el plugin tardó o falló, la app abre igual y los avisos se terminan
    // de programar en segundo plano, sin frenar la pantalla de carga.
    if (resultado.omitidos.contains(PasoOmitido.avisos)) {
      unawaited(_avisosEnSegundoPlano(ref, notificaciones));
    }
    return resultado;
  },
  retry: (_, _) => null,
);

Future<void> _avisosEnSegundoPlano(Ref ref, Notificaciones n) async {
  try {
    await n.inicializar();
    final plan = ref.read(planAvisosProvider);
    if (plan != null) await n.reprogramar(plan);
    debugPrint('Avisos programados en segundo plano: ${plan?.length}');
  } catch (e) {
    debugPrint('No se pudieron iniciar las notificaciones: $e');
  }
}
