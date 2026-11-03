import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dominio/arranque.dart';
import 'estado/arranque_provider.dart';
import 'estado/providers.dart';
import 'pantallas/carga_page.dart';
import 'pantallas/inicio_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Nada de awaits aquí: lo que hay que preparar (fechas, notificaciones,
  // base, pensum y avisos) lo hace arranqueProvider con la pantalla de
  // carga ya visible.
  runApp(const ProviderScope(child: AppAcademica()));
}

class AppAcademica extends StatefulWidget {
  const AppAcademica({super.key});

  @override
  State<AppAcademica> createState() => _AppAcademicaState();
}

class _AppAcademicaState extends State<AppAcademica> {
  bool _primerCuadroPermitido = false;
  bool _glifoPedido = false;

  @override
  void initState() {
    super.initState();
    // La pantalla nativa se queda hasta que Flutter pinta su primer cuadro.
    // Se aplaza ese cuadro hasta que el glifo esté decodificado, para que la
    // pantalla de carga no salga un instante sin logo.
    WidgetsBinding.instance.deferFirstFrame();
    // Por si la imagen nunca responde, no se aplaza más de 2 s.
    Future.delayed(const Duration(seconds: 2), _permitirPrimerCuadro);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_glifoPedido) return;
    _glifoPedido = true;
    precacheImage(const AssetImage(rutaGlifoCarga), context)
        .whenComplete(_permitirPrimerCuadro);
  }

  void _permitirPrimerCuadro() {
    if (_primerCuadroPermitido) return;
    _primerCuadroPermitido = true;
    WidgetsBinding.instance.allowFirstFrame();
  }

  @override
  Widget build(BuildContext context) {
    const semilla = Color(0xFF1A5FB4);
    return MaterialApp(
      title: 'La U',
      debugShowCheckedModeBanner: false,
      // Calendario, botones de diálogos y textos del sistema en español.
      locale: const Locale('es'),
      supportedLocales: const [Locale('es'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: semilla),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: semilla,
          brightness: Brightness.dark,
        ),
      ),
      home: const _PuertaArranque(),
    );
  }
}

/// Muestra la pantalla de carga mientras [arranqueProvider] trabaja y,
/// al terminar, Inicio con un fundido corto (sin espera artificial).
class _PuertaArranque extends ConsumerWidget {
  const _PuertaArranque();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final arranque = ref.watch(arranqueProvider);
    final Widget pantalla;
    if (arranque.hasValue && !arranque.isLoading) {
      pantalla = const Inicio(key: ValueKey('inicio'));
    } else if (arranque.hasError && !arranque.isLoading) {
      final error = arranque.error;
      pantalla = CargaPage(
        key: const ValueKey('carga'),
        error: error is ArranqueFallido ? error.mensaje : mensajeBaseDatos,
        onReintentar: () {
          // Una base nueva (la anterior se cierra) y otra vez el arranque.
          ref.invalidate(baseDatosProvider);
          ref.invalidate(arranqueProvider);
        },
      );
    } else {
      pantalla = const CargaPage(key: ValueKey('carga'));
    }
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: pantalla,
    );
  }
}
