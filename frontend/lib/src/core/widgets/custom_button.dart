// Widgets de botones personalizados reutilizables
// Mantiene consistencia en los estilos de botones en toda la aplicación

import 'package:flutter/material.dart';

/// Botón primario con estilo consistente
class BotonPrimario extends StatelessWidget {
  final String texto;
  final VoidCallback? onPressed;
  final bool estaCargando;
  final bool estaDeshabilitado;
  final IconData? icono;
  final Color colorFondo;
  final Color colorTexto;
  final double elevation;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const BotonPrimario({
    super.key,
    required this.texto,
    this.onPressed,
    this.estaCargando = false,
    this.estaDeshabilitado = false,
    this.icono,
    this.colorFondo = const Color(0xFF137FEC),
    this.colorTexto = Colors.white,
    this.elevation = 2,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
  });

  @override
  Widget build(BuildContext context) {
    final estaActivo = onPressed != null && !estaCargando && !estaDeshabilitado;
    
    return ElevatedButton(
      onPressed: estaActivo ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: colorFondo,
        foregroundColor: colorTexto,
        disabledBackgroundColor: colorFondo.withOpacity(0.5),
        disabledForegroundColor: colorTexto.withOpacity(0.7),
        padding: padding,
        elevation: elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      child: estaCargando
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icono != null) ...[
                  Icon(icono, size: 20),
                  const SizedBox(width: 8),
                ],
                Text(texto),
              ],
            ),
    );
  }
}

/// Botón secundario (outlined)
class BotonSecundario extends StatelessWidget {
  final String texto;
  final VoidCallback? onPressed;
  final bool estaCargando;
  final bool estaDeshabilitado;
  final IconData? icono;
  final Color colorBorde;
  final Color colorTexto;
  final Color? colorFondo;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const BotonSecundario({
    super.key,
    required this.texto,
    this.onPressed,
    this.estaCargando = false,
    this.estaDeshabilitado = false,
    this.icono,
    this.colorBorde = const Color(0xFFD1D5DB),
    this.colorTexto = const Color(0xFF374151),
    this.colorFondo,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
  });

  @override
  Widget build(BuildContext context) {
    final estaActivo = onPressed != null && !estaCargando && !estaDeshabilitado;
    
    return OutlinedButton(
      onPressed: estaActivo ? onPressed : null,
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: estaActivo ? colorBorde : colorBorde.withOpacity(0.5),
          width: 1.5,
        ),
        backgroundColor: colorFondo,
        foregroundColor: colorTexto,
        disabledForegroundColor: colorTexto.withOpacity(0.5),
        padding: padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      child: estaCargando
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF374151)),
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icono != null) ...[
                  Icon(icono, size: 20),
                  const SizedBox(width: 8),
                ],
                Text(texto),
              ],
            ),
    );
  }
}

/// Botón de texto (sin fondo, solo texto)
class BotonTexto extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final bool estaDeshabilitado;
  final IconData? icono;
  final Color colorTexto;
  final Color? colorFondo;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const BotonTexto({
    super.key,
    required this.texto,
    required this.onPressed,
    this.estaDeshabilitado = false,
    this.icono,
    this.colorTexto = const Color(0xFF137FEC),
    this.colorFondo,
    this.borderRadius = 8,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: estaDeshabilitado ? null : onPressed,
      style: TextButton.styleFrom(
        backgroundColor: colorFondo,
        foregroundColor: colorTexto,
        disabledForegroundColor: colorTexto.withOpacity(0.5),
        padding: padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icono != null) ...[
            Icon(icono, size: 20),
            const SizedBox(width: 8),
          ],
          Text(texto),
        ],
      ),
    );
  }
}

/// Botón con icono flotante
class BotonFlotante extends StatelessWidget {
  final IconData icono;
  final VoidCallback onPressed;
  final Color colorFondo;
  final Color colorIcono;
  final double elevation;
  final String? etiqueta;

  const BotonFlotante({
    super.key,
    required this.icono,
    required this.onPressed,
    this.colorFondo = const Color(0xFF137FEC),
    this.colorIcono = Colors.white,
    this.elevation = 6,
    this.etiqueta,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: colorFondo,
      foregroundColor: colorIcono,
      elevation: elevation,
      tooltip: etiqueta,
      child: Icon(icono),
    );
  }
}

/// Botón con gradiente
class BotonGradiente extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final bool estaCargando;
  final IconData? icono;
  final List<Color> colores;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const BotonGradiente({
    super.key,
    required this.texto,
    required this.onPressed,
    this.estaCargando = false,
    this.icono,
    this.colores = const [Color(0xFF137FEC), Color(0xFF0EA5E9)],
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colores,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: colores.first.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: estaCargando ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        child: estaCargando
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icono != null) ...[
                    Icon(icono, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(texto),
                ],
              ),
      ),
    );
  }
}

/// Botón de icono circular
class BotonIconoCircular extends StatelessWidget {
  final IconData icono;
  final VoidCallback onPressed;
  final Color colorFondo;
  final Color colorIcono;
  final double tamaño;
  final double elevation;
  final String? tooltip;

  const BotonIconoCircular({
    super.key,
    required this.icono,
    required this.onPressed,
    this.colorFondo = const Color(0xFF137FEC),
    this.colorIcono = Colors.white,
    this.tamaño = 48,
    this.elevation = 2,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamaño,
      height: tamaño,
      decoration: BoxDecoration(
        color: colorFondo,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: elevation * 2,
            offset: Offset(0, elevation),
          ),
        ],
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icono, color: colorIcono),
        iconSize: tamaño * 0.5,
        padding: EdgeInsets.zero,
        tooltip: tooltip,
      ),
    );
  }
}

/// Botón de toggle (on/off)
class BotonToggle extends StatefulWidget {
  final bool valorInicial;
  final ValueChanged<bool> onChanged;
  final String textoActivado;
  final String textoDesactivado;
  final Color colorActivado;
  final Color colorDesactivado;

  const BotonToggle({
    super.key,
    required this.valorInicial,
    required this.onChanged,
    this.textoActivado = 'Activado',
    this.textoDesactivado = 'Desactivado',
    this.colorActivado = const Color(0xFF137FEC),
    this.colorDesactivado = const Color(0xFFD1D5DB),
  });

  @override
  State<BotonToggle> createState() => _BotonToggleState();
}

class _BotonToggleState extends State<BotonToggle> {
  late bool _estaActivado;

  @override
  void initState() {
    super.initState();
    _estaActivado = widget.valorInicial;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _estaActivado = !_estaActivado;
        });
        widget.onChanged(_estaActivado);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _estaActivado ? widget.colorActivado : widget.colorDesactivado,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _estaActivado ? Icons.toggle_on : Icons.toggle_off,
              color: Colors.white,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              _estaActivado ? widget.textoActivado : widget.textoDesactivado,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Grupo de botones en fila
class GrupoBotones extends StatelessWidget {
  final List<Widget> botones;
  final MainAxisAlignment alineacion;
  final double separacion;

  const GrupoBotones({
    super.key,
    required this.botones,
    this.alineacion = MainAxisAlignment.start,
    this.separacion = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: alineacion,
      children: [
        for (int i = 0; i < botones.length; i++) ...[
          if (i > 0) SizedBox(width: separacion),
          botones[i],
        ],
      ],
    );
  }
}