// Diálogos de confirmación reutilizables
// Para confirmar acciones importantes del usuario

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/logger.dart';

/// Diálogo de confirmación estándar
class DialogoConfirmacion extends StatelessWidget {
  final String titulo;
  final String contenido;
  final String textoConfirmar;
  final String textoCancelar;
  final VoidCallback onConfirmar;
  final VoidCallback? onCancelar;
  final IconData? icono;
  final Color colorIcono;
  final bool esDestructivo;

  const DialogoConfirmacion({
    super.key,
    required this.titulo,
    required this.contenido,
    required this.textoConfirmar,
    required this.textoCancelar,
    required this.onConfirmar,
    this.onCancelar,
    this.icono,
    this.colorIcono = const Color(0xFF137FEC),
    this.esDestructivo = false,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icono (opcional)
            if (icono != null) ...[
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: colorIcono.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icono,
                  color: colorIcono,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),
            ],
            
            // Título
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111418),
                height: 1.3,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 12),
            
            // Contenido
            Text(
              contenido,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 24),
            
            // Botones de acción
            Row(
              children: [
                // Botón cancelar
                Expanded(
                  child: BotonSecundario(
                    texto: textoCancelar,
                    onPressed: () {
                      Navigator.of(context).pop();
                      onCancelar?.call();
                    },
                    borderRadius: 12,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
                
                const SizedBox(width: 12),
                
                // Botón confirmar
                Expanded(
                  child: BotonPrimario(
                    texto: textoConfirmar,
                    onPressed: () {
                      Navigator.of(context).pop();
                      onConfirmar();
                    },
                    colorFondo: esDestructivo
                        ? const Color(0xFFDC2626)
                        : const Color(0xFF137FEC),
                    borderRadius: 12,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Diálogo de confirmación con campo de texto
class DialogoConfirmacionConEntrada extends StatefulWidget {
  final String titulo;
  final String contenido;
  final String textoConfirmar;
  final String textoCancelar;
  final String? etiquetaCampo;
  final String? valorInicial;
  final String? textoAyuda;
  final bool requiereConfirmacionTexto;
  final String? textoConfirmacion;
  final ValueChanged<String> onConfirmar;
  final VoidCallback? onCancelar;

  const DialogoConfirmacionConEntrada({
    super.key,
    required this.titulo,
    required this.contenido,
    required this.textoConfirmar,
    required this.textoCancelar,
    this.etiquetaCampo,
    this.valorInicial,
    this.textoAyuda,
    this.requiereConfirmacionTexto = false,
    this.textoConfirmacion,
    required this.onConfirmar,
    this.onCancelar,
  });

  @override
  State<DialogoConfirmacionConEntrada> createState() =>
      _DialogoConfirmacionConEntradaState();
}

class _DialogoConfirmacionConEntradaState
    extends State<DialogoConfirmacionConEntrada> {
  final TextEditingController _controlador = TextEditingController();
  bool _habilitarConfirmacion = false;

  @override
  void initState() {
    super.initState();
    _controlador.text = widget.valorInicial ?? '';
    _controlador.addListener(_validarEntrada);
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  void _validarEntrada() {
    if (widget.requiereConfirmacionTexto) {
      setState(() {
        _habilitarConfirmacion = _controlador.text.trim() ==
            (widget.textoConfirmacion ?? 'CONFIRMAR');
      });
    } else {
      setState(() {
        _habilitarConfirmacion = _controlador.text.trim().isNotEmpty;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título
            Text(
              widget.titulo,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111418),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Contenido
            Text(
              widget.contenido,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Campo de entrada
            TextField(
              controller: _controlador,
              decoration: InputDecoration(
                labelText: widget.etiquetaCampo ?? 'Ingresa el texto',
                hintText: widget.requiereConfirmacionTexto
                    ? 'Escribe "${widget.textoConfirmacion ?? 'CONFIRMAR'}"'
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              maxLines: 1,
              onChanged: (value) => _validarEntrada(),
            ),
            
            if (widget.textoAyuda != null) ...[
              const SizedBox(height: 8),
              Text(
                widget.textoAyuda!,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
            
            const SizedBox(height: 24),
            
            // Botones de acción
            Row(
              children: [
                // Botón cancelar
                Expanded(
                  child: BotonSecundario(
                    texto: widget.textoCancelar,
                    onPressed: () {
                      Navigator.of(context).pop();
                      widget.onCancelar?.call();
                    },
                    borderRadius: 12,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
                
                const SizedBox(width: 12),
                
                // Botón confirmar
                Expanded(
                  child: BotonPrimario(
                    texto: widget.textoConfirmar,
                    onPressed: _habilitarConfirmacion
                        ? () {
                            Navigator.of(context).pop();
                            widget.onConfirmar(_controlador.text.trim());
                          }
                        : null,
                    borderRadius: 12,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Diálogo de confirmación con opciones
class DialogoOpciones extends StatelessWidget {
  final String titulo;
  final String contenido;
  final List<OpcionDialogo> opciones;
  final String? textoCancelar;

  const DialogoOpciones({
    super.key,
    required this.titulo,
    required this.contenido,
    required this.opciones,
    this.textoCancelar = 'Cancelar',
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111418),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Contenido
            Text(
              contenido,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Lista de opciones
            Column(
              children: opciones
                  .map(
                    (opcion) => Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            opcion.icono,
                            color: opcion.color,
                          ),
                          title: Text(
                            opcion.titulo,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          subtitle: opcion.subtitulo != null
                              ? Text(
                                  opcion.subtitulo!,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                  ),
                                )
                              : null,
                          trailing: const Icon(
                            Icons.chevron_right_rounded,
                            color: Colors.grey,
                          ),
                          onTap: () {
                            Navigator.of(context).pop();
                            opcion.onSeleccionar();
                          },
                        ),
                        if (opcion != opciones.last)
                          const Divider(height: 8),
                      ],
                    ),
                  )
                  .toList(),
            ),
            
            if (textoCancelar != null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: BotonSecundario(
                  texto: textoCancelar!,
                  onPressed: () => Navigator.of(context).pop(),
                  borderRadius: 12,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Modelo para opciones de diálogo
class OpcionDialogo {
  final String titulo;
  final String? subtitulo;
  final IconData icono;
  final Color color;
  final VoidCallback onSeleccionar;

  OpcionDialogo({
    required this.titulo,
    this.subtitulo,
    required this.icono,
    this.color = const Color(0xFF137FEC),
    required this.onSeleccionar,
  });
}

/// Helper para mostrar diálogos de confirmación
class DialogoHelper {
  /// Muestra diálogo de confirmación estándar
  static Future<bool?> mostrarConfirmacion({
    required BuildContext context,
    required String titulo,
    required String contenido,
    String textoConfirmar = 'Confirmar',
    String textoCancelar = 'Cancelar',
    IconData? icono,
    bool esDestructivo = false,
  }) async {
    final resultado = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (context) => DialogoConfirmacion(
        titulo: titulo,
        contenido: contenido,
        textoConfirmar: textoConfirmar,
        textoCancelar: textoCancelar,
        onConfirmar: () => Navigator.of(context).pop(true),
        onCancelar: () => Navigator.of(context).pop(false),
        icono: icono,
        esDestructivo: esDestructivo,
      ),
    );
    
    return resultado;
  }

  /// Muestra diálogo para confirmar eliminación
  static Future<bool?> mostrarConfirmacionEliminacion({
    required BuildContext context,
    required String elemento,
  }) async {
    return mostrarConfirmacion(
      context: context,
      titulo: 'Eliminar $elemento',
      contenido: '¿Estás seguro de que deseas eliminar este $elemento? '
          'Esta acción no se puede deshacer.',
      textoConfirmar: 'Eliminar',
      icono: Icons.delete_outline,
      esDestructivo: true,
    );
  }

  /// Muestra diálogo con entrada de texto
  static Future<String?> mostrarConfirmacionConEntrada({
    required BuildContext context,
    required String titulo,
    required String contenido,
    String? etiquetaCampo,
    String? valorInicial,
    String textoConfirmar = 'Confirmar',
    String textoCancelar = 'Cancelar',
  }) async {
    String? resultado;
    
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => DialogoConfirmacionConEntrada(
        titulo: titulo,
        contenido: contenido,
        textoConfirmar: textoConfirmar,
        textoCancelar: textoCancelar,
        etiquetaCampo: etiquetaCampo,
        valorInicial: valorInicial,
        onConfirmar: (valor) => resultado = valor,
      ),
    );
    
    return resultado;
  }

  /// Muestra diálogo con opciones
  static Future<void> mostrarOpciones({
    required BuildContext context,
    required String titulo,
    required String contenido,
    required List<OpcionDialogo> opciones,
    String? textoCancelar,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => DialogoOpciones(
        titulo: titulo,
        contenido: contenido,
        opciones: opciones,
        textoCancelar: textoCancelar,
      ),
    );
  }
}