import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/avisos.dart';
import '../estado/agenda_provider.dart';
import '../estado/avisos_provider.dart';
import '../estado/navegacion_provider.dart';
import 'agenda_page.dart';
import 'horario_page.dart';
import 'hoy_page.dart';
import 'materias_page.dart';
import 'notas_page.dart';

/// Barra de navegación con los 5 destinos (D-011, D-024). Además mantiene
/// los avisos programados al día y abre la Agenda al tocar uno.
class Inicio extends ConsumerStatefulWidget {
  const Inicio({super.key});

  @override
  ConsumerState<Inicio> createState() => _InicioState();
}

class _InicioState extends ConsumerState<Inicio> {
  StreamSubscription<void>? _toques;

  /// El permiso de notificaciones se pide una sola vez por sesión, la
  /// primera vez que hay avisos que programar.
  static bool _permisoPedido = false;

  @override
  void initState() {
    super.initState();
    // El pensum incluido y la primera resincronización de avisos ya los
    // hizo la pantalla de carga (arranqueProvider).
    final notificaciones = ref.read(notificacionesProvider);
    _toques = notificaciones.toques.listen((_) => _abrirAgenda());
    if (notificaciones.abiertaDesdeAviso) {
      notificaciones.abiertaDesdeAviso = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => _abrirAgenda());
    }
    // Cada vez que cambia el plan (una tarea, una nota, una materia o un
    // recordatorio), se reprograma. Al abrir no hace falta: lo hizo la
    // carga; solo queda pedir el permiso si hay avisos.
    ref.listenManual<List<Aviso>?>(
      planAvisosProvider,
      (_, plan) {
        if (plan != null) _sincronizar(plan);
      },
    );
    final plan = ref.read(planAvisosProvider);
    if (plan != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _pedirPermiso(plan));
    }
  }

  @override
  void dispose() {
    _toques?.cancel();
    super.dispose();
  }

  Future<void> _sincronizar(List<Aviso> plan) async {
    await ref.read(notificacionesProvider).reprogramar(plan);
    await _pedirPermiso(plan);
  }

  Future<void> _pedirPermiso(List<Aviso> plan) async {
    if (!mounted || plan.isEmpty || _permisoPedido) return;
    _permisoPedido = true;
    final notificaciones = ref.read(notificacionesProvider);
    if (!await notificaciones.permitidas()) {
      await notificaciones.pedirPermiso();
    }
  }

  void _abrirAgenda() {
    if (!mounted) return;
    ref.read(vistaAgendaProvider.notifier).elegir(VistaAgenda.lista);
    ref.read(destinoProvider.notifier).ir(Destino.agenda);
    Navigator.of(context).popUntil((ruta) => ruta.isFirst);
  }

  /// En el mismo orden que [Destino].
  static const _paginas = <Widget>[
    HoyPage(),
    MateriasPage(),
    NotasPage(),
    HorarioPage(),
    AgendaPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final destino = ref.watch(destinoProvider);
    return Scaffold(
      body: SafeArea(child: _paginas[destino.index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: destino.index,
        onDestinationSelected: (i) =>
            ref.read(destinoProvider.notifier).ir(Destino.values[i]),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today_outlined),
            selectedIcon: Icon(Icons.today),
            label: 'Hoy',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Materias',
          ),
          NavigationDestination(
            icon: Icon(Icons.grading_outlined),
            selectedIcon: Icon(Icons.grading),
            label: 'Notas',
          ),
          NavigationDestination(
            icon: Icon(Icons.schedule_outlined),
            selectedIcon: Icon(Icons.schedule),
            label: 'Horario',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            selectedIcon: Icon(Icons.event_note),
            label: 'Agenda',
          ),
        ],
      ),
    );
  }
}
