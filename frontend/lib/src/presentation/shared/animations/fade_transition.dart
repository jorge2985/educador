// Animaciones de fade (desvanecimiento) reutilizables
// Para transiciones suaves entre elementos de la UI

import 'package:flutter/material.dart';

/// Widget que envuelve otro widget con animación de fade in
class FadeInWidget extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final double inicioOpacidad;
  final double finOpacidad;
  final VoidCallback? onCompletado;

  const FadeInWidget({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 300),
    this.curva = Curves.easeInOut,
    this.inicioOpacidad = 0.0,
    this.finOpacidad = 1.0,
    this.onCompletado,
  });

  @override
  State<FadeInWidget> createState() => _FadeInWidgetState();
}

class _FadeInWidgetState extends State<FadeInWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<double> _animacion;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacion = Tween<double>(
      begin: widget.inicioOpacidad,
      end: widget.finOpacidad,
    ).animate(
      CurvedAnimation(
        parent: _controlador,
        curve: widget.curva,
      ),
    );
    
    _controlador.forward().then((_) {
      widget.onCompletado?.call();
    });
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animacion,
      builder: (context, child) {
        return Opacity(
          opacity: _animacion.value,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Widget que envuelve otro widget con animación de fade out
class FadeOutWidget extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final double inicioOpacidad;
  final double finOpacidad;
  final VoidCallback? onCompletado;
  final bool iniciarAutomáticamente;

  const FadeOutWidget({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 300),
    this.curva = Curves.easeInOut,
    this.inicioOpacidad = 1.0,
    this.finOpacidad = 0.0,
    this.onCompletado,
    this.iniciarAutomáticamente = true,
  });

  @override
  State<FadeOutWidget> createState() => _FadeOutWidgetState();
}

class _FadeOutWidgetState extends State<FadeOutWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<double> _animacion;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacion = Tween<double>(
      begin: widget.inicioOpacidad,
      end: widget.finOpacidad,
    ).animate(
      CurvedAnimation(
        parent: _controlador,
        curve: widget.curva,
      ),
    );
    
    if (widget.iniciarAutomáticamente) {
      _controlador.forward().then((_) {
        widget.onCompletado?.call();
      });
    }
  }

  /// Inicia la animación manualmente
  void iniciar() {
    _controlador.forward().then((_) {
      widget.onCompletado?.call();
    });
  }

  /// Reinicia la animación
  void reiniciar() {
    _controlador.reset();
    _controlador.forward();
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animacion,
      builder: (context, child) {
        return Opacity(
          opacity: _animacion.value,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Widget con animación de fade in secuencial para listas
class FadeInLista extends StatelessWidget {
  final List<Widget> children;
  final Duration intervalo;
  final Duration duracion;
  final Curve curva;
  final Axis direccion;

  const FadeInLista({
    super.key,
    required this.children,
    this.intervalo = const Duration(milliseconds: 100),
    this.duracion = const Duration(milliseconds: 300),
    this.curva = Curves.easeInOut,
    this.direccion = Axis.vertical,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < children.length; i++)
          FadeInWidget(
            child: children[i],
            duracion: duracion,
            curva: curva,
            inicioOpacidad: 0.0,
            finOpacidad: 1.0,
          ),
      ],
    );
  }
}

/// Widget con animación de fade in al aparecer en pantalla
class FadeInOnAparecer extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final double desplazamiento;
  final bool animarVerticalmente;

  const FadeInOnAparecer({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 500),
    this.curva = Curves.easeOut,
    this.desplazamiento = 20.0,
    this.animarVerticalmente = true,
  });

  @override
  State<FadeInOnAparecer> createState() => _FadeInOnAparecerState();
}

class _FadeInOnAparecerState extends State<FadeInOnAparecer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<double> _animacionOpacidad;
  late Animation<double> _animacionDesplazamiento;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacionOpacidad = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controlador,
        curve: widget.curva,
      ),
    );
    
    _animacionDesplazamiento = Tween<double>(
      begin: widget.desplazamiento,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _controlador,
        curve: widget.curva,
      ),
    );
    
    // Iniciar animación después de un breve delay
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _controlador.forward();
      }
    });
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controlador,
      builder: (context, child) {
        return Opacity(
          opacity: _animacionOpacidad.value,
          child: Transform.translate(
            offset: Offset(
              0,
              widget.animarVerticalmente ? _animacionDesplazamiento.value : 0,
            ),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Widget con animación de fade para imágenes
class FadeInImagen extends StatelessWidget {
  final String url;
  final Widget? placeholder;
  final Widget? errorWidget;
  final Duration duracionFade;
  final BoxFit fit;
  final double? ancho;
  final double? alto;

  const FadeInImagen({
    super.key,
    required this.url,
    this.placeholder,
    this.errorWidget,
    this.duracionFade = const Duration(milliseconds: 500),
    this.fit = BoxFit.cover,
    this.ancho,
    this.alto,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInWidget(
      duracion: duracionFade,
      child: Image.network(
        url,
        width: ancho,
        height: alto,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          
          return placeholder ??
              Container(
                width: ancho,
                height: alto,
                color: Colors.grey.shade200,
                child: const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                ),
              );
        },
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ??
              Container(
                width: ancho,
                height: alto,
                color: Colors.grey.shade200,
                child: const Center(
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: Colors.grey,
                  ),
                ),
              );
        },
      ),
    );
  }
}

/// Mixin para agregar funcionalidad de fade a StatefulWidgets
mixin FadeAnimationMixin<T extends StatefulWidget> on State<T> {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  /// Inicializa el controlador de animación
  void inicializarFadeAnimation({
    Duration duracion = const Duration(milliseconds: 300),
    Curve curva = Curves.easeInOut,
    double inicio = 0.0,
    double fin = 1.0,
  }) {
    _fadeController = AnimationController(
      duration: duracion,
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: inicio, end: fin).animate(
      CurvedAnimation(parent: _fadeController, curve: curva),
    );
  }

  /// Inicia la animación de fade in
  void fadeIn() {
    _fadeController.forward();
  }

  /// Inicia la animación de fade out
  void fadeOut() {
    _fadeController.reverse();
  }

  /// Obtiene el widget animado
  Widget construirConFade(Widget child) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: child,
        );
      },
      child: child,
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }
}