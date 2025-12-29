// Animaciones de slide (deslizamiento) reutilizables
// Para transiciones entre pantallas y elementos

import 'package:flutter/material.dart';

/// Widget con animación de slide in desde abajo
class SlideInDesdeAbajo extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final double distancia;
  final VoidCallback? onCompletado;

  const SlideInDesdeAbajo({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 400),
    this.curva = Curves.easeOut,
    this.distancia = 50.0,
    this.onCompletado,
  });

  @override
  State<SlideInDesdeAbajo> createState() => _SlideInDesdeAbajoState();
}

class _SlideInDesdeAbajoState extends State<SlideInDesdeAbajo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<Offset> _animacion;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacion = Tween<Offset>(
      begin: Offset(0, widget.distancia / 100),
      end: Offset.zero,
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
    return SlideTransition(
      position: _animacion,
      child: widget.child,
    );
  }
}

/// Widget con animación de slide in desde arriba
class SlideInDesdeArriba extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final double distancia;
  final VoidCallback? onCompletado;

  const SlideInDesdeArriba({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 400),
    this.curva = Curves.easeOut,
    this.distancia = 50.0,
    this.onCompletado,
  });

  @override
  State<SlideInDesdeArriba> createState() => _SlideInDesdeArribaState();
}

class _SlideInDesdeArribaState extends State<SlideInDesdeArriba>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<Offset> _animacion;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacion = Tween<Offset>(
      begin: Offset(0, -widget.distancia / 100),
      end: Offset.zero,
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
    return SlideTransition(
      position: _animacion,
      child: widget.child,
    );
  }
}

/// Widget con animación de slide in desde la izquierda
class SlideInDesdeIzquierda extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final double distancia;
  final VoidCallback? onCompletado;

  const SlideInDesdeIzquierda({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 400),
    this.curva = Curves.easeOut,
    this.distancia = 100.0,
    this.onCompletado,
  });

  @override
  State<SlideInDesdeIzquierda> createState() => _SlideInDesdeIzquierdaState();
}

class _SlideInDesdeIzquierdaState extends State<SlideInDesdeIzquierda>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<Offset> _animacion;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacion = Tween<Offset>(
      begin: Offset(-widget.distancia / 100, 0),
      end: Offset.zero,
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
    return SlideTransition(
      position: _animacion,
      child: widget.child,
    );
  }
}

/// Widget con animación de slide in desde la derecha
class SlideInDesdeDerecha extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final double distancia;
  final VoidCallback? onCompletado;

  const SlideInDesdeDerecha({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 400),
    this.curva = Curves.easeOut,
    this.distancia = 100.0,
    this.onCompletado,
  });

  @override
  State<SlideInDesdeDerecha> createState() => _SlideInDesdeDerechaState();
}

class _SlideInDesdeDerechaState extends State<SlideInDesdeDerecha>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<Offset> _animacion;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacion = Tween<Offset>(
      begin: Offset(widget.distancia / 100, 0),
      end: Offset.zero,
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
    return SlideTransition(
      position: _animacion,
      child: widget.child,
    );
  }
}

/// Widget con animación de slide out hacia abajo
class SlideOutHaciaAbajo extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final double distancia;
  final VoidCallback? onCompletado;

  const SlideOutHaciaAbajo({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 400),
    this.curva = Curves.easeIn,
    this.distancia = 50.0,
    this.onCompletado,
  });

  @override
  State<SlideOutHaciaAbajo> createState() => _SlideOutHaciaAbajoState();
}

class _SlideOutHaciaAbajoState extends State<SlideOutHaciaAbajo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<Offset> _animacion;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacion = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(0, widget.distancia / 100),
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
    return SlideTransition(
      position: _animacion,
      child: widget.child,
    );
  }
}

/// Widget con animación combinada de slide y fade
class SlideYFadeIn extends StatefulWidget {
  final Widget child;
  final Duration duracion;
  final Curve curva;
  final Offset desplazamientoInicial;
  final double opacidadInicial;

  const SlideYFadeIn({
    super.key,
    required this.child,
    this.duracion = const Duration(milliseconds: 500),
    this.curva = Curves.easeOut,
    this.desplazamientoInicial = const Offset(0, 0.1),
    this.opacidadInicial = 0.0,
  });

  @override
  State<SlideYFadeIn> createState() => _SlideYFadeInState();
}

class _SlideYFadeInState extends State<SlideYFadeIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<Offset> _animacionSlide;
  late Animation<double> _animacionFade;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacionSlide = Tween<Offset>(
      begin: widget.desplazamientoInicial,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controlador,
        curve: widget.curva,
      ),
    );
    
    _animacionFade = Tween<double>(
      begin: widget.opacidadInicial,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controlador,
        curve: widget.curva,
      ),
    );
    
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
      animation: _controlador,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            _animacionSlide.value.dx * MediaQuery.of(context).size.width,
            _animacionSlide.value.dy * MediaQuery.of(context).size.height,
          ),
          child: Opacity(
            opacity: _animacionFade.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Widget con animación de slide para elementos de lista
class SlideInItemLista extends StatelessWidget {
  final Widget child;
  final int indice;
  final Duration duracion;
  final Curve curva;
  final Offset desplazamiento;

  const SlideInItemLista({
    super.key,
    required this.child,
    required this.indice,
    this.duracion = const Duration(milliseconds: 400),
    this.curva = Curves.easeOut,
    this.desplazamiento = const Offset(0.1, 0),
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<Offset>(
      duration: Duration(milliseconds: duracion.inMilliseconds + (indice * 100)),
      curve: curva,
      tween: Tween<Offset>(
        begin: desplazamiento,
        end: Offset.zero,
      ),
      child: child,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(
            value.dx * MediaQuery.of(context).size.width,
            value.dy * MediaQuery.of(context).size.height,
          ),
          child: child,
        );
      },
    );
  }
}

/// Widget con animación de slide para tarjetas
class SlideInTarjeta extends StatefulWidget {
  final Widget child;
  final Duration retraso;
  final Duration duracion;
  final Curve curva;

  const SlideInTarjeta({
    super.key,
    required this.child,
    this.retraso = Duration.zero,
    this.duracion = const Duration(milliseconds: 400),
    this.curva = Curves.easeOut,
  });

  @override
  State<SlideInTarjeta> createState() => _SlideInTarjetaState();
}

class _SlideInTarjetaState extends State<SlideInTarjeta>
    with SingleTickerProviderStateMixin {
  late AnimationController _controlador;
  late Animation<Offset> _animacion;

  @override
  void initState() {
    super.initState();
    
    _controlador = AnimationController(
      duration: widget.duracion,
      vsync: this,
    );
    
    _animacion = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controlador,
        curve: widget.curva,
      ),
    );
    
    Future.delayed(widget.retraso, () {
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
    return SlideTransition(
      position: _animacion,
      child: widget.child,
    );
  }
}

/// Mixin para agregar funcionalidad de slide a StatefulWidgets
mixin SlideAnimationMixin<T extends StatefulWidget> on State<T> {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  /// Inicializa el controlador de animación de slide
  void inicializarSlideAnimation({
    Duration duracion = const Duration(milliseconds: 400),
    Curve curva = Curves.easeOut,
    Offset desplazamientoInicial = const Offset(0.1, 0),
  }) {
    _slideController = AnimationController(
      duration: duracion,
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: desplazamientoInicial,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _slideController,
        curve: curva,
      ),
    );
  }

  /// Inicia la animación de slide in
  void slideIn() {
    _slideController.forward();
  }

  /// Inicia la animación de slide out
  void slideOut() {
    _slideController.reverse();
  }

  /// Obtiene el widget animado
  Widget construirConSlide(Widget child) {
    return SlideTransition(
      position: _slideAnimation,
      child: child,
    );
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }
}