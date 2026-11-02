import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'pantallas/inicio_page.dart';
import 'servicios/notificaciones.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Nombres de días y meses en español para el calendario de la Agenda.
  await initializeDateFormatting('es');
  // Zonas horarias y plugin de notificaciones. Si algo falla, la app abre
  // igual (solo sin avisos).
  try {
    await Notificaciones.instancia.inicializar();
  } catch (e) {
    debugPrint('No se pudieron iniciar las notificaciones: $e');
  }
  runApp(const ProviderScope(child: AppAcademica()));
}

class AppAcademica extends StatelessWidget {
  const AppAcademica({super.key});

  @override
  Widget build(BuildContext context) {
    const semilla = Color(0xFF1A5FB4);
    return MaterialApp(
      title: 'App académica',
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
      home: const Inicio(),
    );
  }
}
