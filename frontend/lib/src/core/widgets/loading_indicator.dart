// Widgets de indicadores de carga reutilizables
// Centraliza todos los tipos de loading para consistencia en la UI

import 'package:flutter/material.dart';

/// Indicador de carga circular estándar
class LoadingCircular extends StatelessWidget {
  final double tamaño;
  final Color color;
  final String? texto;

  const LoadingCircular({
    super.key,
    this.tamaño = 24,
    this.color = const Color(0xFF137FEC),
    this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: tamaño,
          height: tamaño,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        if (texto != null) ...[
          const SizedBox(height: 12),
          Text(
            texto!,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ],
    );
  }
}

/// Indicador de carga con animación personalizada
class LoadingPulsante extends StatefulWidget {
  final Color colorPrimario;
  final Color colorSecundario;
  final double tamaño;

  const LoadingPulsante({
    super.key,
    this.colorPrimario = const Color(0xFF137FEC),
    this.colorSecundario = const Color(0xFF0EA5E9),
    this.tamaño = 50,
  });

  @override
  State<LoadingPulsante> createState() => _LoadingPulsanteState();
}

class _LoadingPulsanteState extends State<LoadingPulsante>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animacion;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    
    _animacion = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animacion,
      builder: (context, child) {
        return Transform.scale(
          scale: _animacion.value,
          child: Container(
            width: widget.tamaño,
            height: widget.tamaño,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  widget.colorPrimario,
                  widget.colorSecundario,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.colorPrimario.withOpacity(0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(
              Icons.school_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
        );
      },
    );
  }
}

/// Indicador de carga para botones
class LoadingBoton extends StatelessWidget {
  final Color color;

  const LoadingBoton({
    super.key,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}

/// Indicador de carga con skeleton (placeholder)
class LoadingSkeleton extends StatelessWidget {
  final double ancho;
  final double alto;
  final double borderRadius;
  final Color colorBase;
  final Color colorResaltado;

  const LoadingSkeleton({
    super.key,
    this.ancho = double.infinity,
    this.alto = 20,
    this.borderRadius = 8,
    this.colorBase = const Color(0xFFE5E7EB),
    this.colorResaltado = const Color(0xFFF3F4F6),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ancho,
      height: alto,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            colorBase,
            colorResaltado,
            colorBase,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}

/// Widget para mostrar loading overlay sobre el contenido
class LoadingOverlay extends StatelessWidget {
  final bool estaVisible;
  final String? mensaje;
  final Color colorFondo;
  final bool bloqueaInteraccion;

  const LoadingOverlay({
    super.key,
    required this.estaVisible,
    this.mensaje,
    this.colorFondo = const Color(0x80000000),
    this.bloqueaInteraccion = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!estaVisible) return const SizedBox.shrink();

    return Stack(
      children: [
        // Fondo semitransparente
        if (bloqueaInteraccion)
          Positioned.fill(
            child: Container(
              color: colorFondo,
              child: GestureDetector(
                onTap: () {}, // Bloquea interacciones
                behavior: HitTestBehavior.opaque,
              ),
            ),
          ),
        
        // Contenido del loading
        Positioned.fill(
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LoadingCircular(tamaño: 32),
                  if (mensaje != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      mensaje!,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Mixin para manejar estado de loading en StatefulWidgets
mixin LoadingStateMixin<T extends StatefulWidget> on State<T> {
  bool _estaCargando = false;

  bool get estaCargando => _estaCargando;

  void iniciarCarga() {
    setState(() {
      _estaCargando = true;
    });
  }

  void detenerCarga() {
    setState(() {
      _estaCargando = false;
    });
  }

  Future<T> ejecutarConLoading<T>(Future<T> Function() funcion) async {
    iniciarCarga();
    try {
      final resultado = await funcion();
      detenerCarga();
      return resultado;
    } catch (error) {
      detenerCarga();
      rethrow;
    }
  }
}