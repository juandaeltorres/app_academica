import 'package:flutter/material.dart';

/// Colores de la pantalla de carga (05-marca.md, D-012).
const colorFondoCarga = Color(0xFF1A5FB4);
const _colorBarra = Color(0xFFD6E3FF);
const _colorTitulos = Color(0xFF0E2A4D);

/// El mismo PNG que usa flutter_native_splash (pantalla nativa y Android
/// 12+): lienzo de 288 dp con el glifo centrado. Pintarlo con el mismo
/// tamaño y centrado en toda la pantalla lo deja justo encima del nativo.
const rutaGlifoCarga = 'assets/carga/glifo_carga.png';
const ladoGlifoCarga = 288.0;

/// Distancia del centro de la pantalla al borde de arriba de la barra (o
/// del mensaje de error). La U termina unos 69 dp debajo del centro.
const _bajoElCentro = 96.0;

/// Pantalla de carga: fondo azul, el glifo de La U y una barra
/// indeterminada. Si [error] no es null, en lugar de la barra muestra el
/// mensaje y el botón "Reintentar".
class CargaPage extends StatelessWidget {
  const CargaPage({super.key, this.error, this.onReintentar});

  final String? error;
  final VoidCallback? onReintentar;

  @override
  Widget build(BuildContext context) {
    final error = this.error;
    return ColoredBox(
      color: colorFondoCarga,
      child: LayoutBuilder(
        builder: (context, limites) => Stack(
          children: [
            const Positioned.fill(
              child: Center(
                child: Image(
                  image: AssetImage(rutaGlifoCarga),
                  width: ladoGlifoCarga,
                  height: ladoGlifoCarga,
                  filterQuality: FilterQuality.medium,
                  gaplessPlayback: true,
                  semanticLabel: 'La U',
                ),
              ),
            ),
            Positioned(
              top: limites.maxHeight / 2 + _bajoElCentro,
              left: 24,
              right: 24,
              child: Center(
                child: error == null
                    ? const _BarraCarga()
                    : _MensajeError(error, onReintentar),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarraCarga extends StatelessWidget {
  const _BarraCarga();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: LinearProgressIndicator(
        minHeight: 4,
        borderRadius: BorderRadius.circular(2),
        color: _colorBarra,
        backgroundColor: _colorTitulos.withValues(alpha: 0.35),
        semanticsLabel: 'Cargando',
      ),
    );
  }
}

class _MensajeError extends StatelessWidget {
  const _MensajeError(this.mensaje, this.onReintentar);

  final String mensaje;
  final VoidCallback? onReintentar;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          mensaje,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(color: Colors.white),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: onReintentar,
          style: FilledButton.styleFrom(
            backgroundColor: _colorBarra,
            foregroundColor: _colorTitulos,
          ),
          child: const Text('Reintentar'),
        ),
      ],
    );
  }
}
