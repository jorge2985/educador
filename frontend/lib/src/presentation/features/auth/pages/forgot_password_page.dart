// Página para recuperar contraseña
// Permite a los usuarios solicitar un enlace para restablecer su contraseña

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../../../../core/utils/logger.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recuperar Contraseña'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocProvider(
        create: (context) => AuthBloc(
          authRepository: context.read(),
        ),
        child: const _ForgotPasswordPageContent(),
      ),
    );
  }
}

class _ForgotPasswordPageContent extends StatelessWidget {
  const _ForgotPasswordPageContent();

  @override
  Widget build(BuildContext context) {
    final correoController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, estado) {
        _manejarCambiosDeEstado(context, estado);
      },
      builder: (context, estado) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                
                // Icono ilustrativo
                _buildIconoIlustrativo(),
                
                const SizedBox(height: 24),
                
                // Título y descripción
                _buildEncabezado(),
                
                const SizedBox(height: 32),
                
                // Campo de correo electrónico
                _buildCampoCorreo(correoController),
                
                const SizedBox(height: 24),
                
                // Botón para enviar enlace
                _buildBotonEnviar(
                  context,
                  estado,
                  formKey,
                  correoController,
                ),
                
                const SizedBox(height: 20),
                
                // Información adicional
                _buildInformacionAdicional(),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget para icono ilustrativo
  Widget _buildIconoIlustrativo() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: const Color(0xFF137FEC).withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.lock_reset_outlined,
        size: 60,
        color: Color(0xFF137FEC),
      ),
    );
  }

  // Widget para encabezado
  Widget _buildEncabezado() {
    return Column(
      children: [
        const Text(
          '¿Olvidaste tu contraseña?',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
          textAlign: TextAlign.center,
        ),
        
        const SizedBox(height: 12),
        
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Ingresa tu correo electrónico y te enviaremos un enlace para restablecer tu contraseña.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  // Widget para campo de correo
  Widget _buildCampoCorreo(TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'Correo electrónico',
        hintText: 'ejemplo@correo.com',
        prefixIcon: const Icon(Icons.email_outlined),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Por favor ingresa tu correo';
        }
        if (!value.contains('@') || !value.contains('.')) {
          return 'Ingresa un correo válido';
        }
        return null;
      },
      textInputAction: TextInputAction.done,
    );
  }

  // Widget para botón de enviar
  Widget _buildBotonEnviar(
    BuildContext context,
    AuthState estado,
    GlobalKey<FormState> formKey,
    TextEditingController correoController,
  ) {
    return ElevatedButton(
      onPressed: estado.estaCargando
          ? null
          : () {
              if (formKey.currentState!.validate()) {
                context.read<AuthBloc>().add(
                      RecuperarContrasenaEvent(
                        correo: correoController.text.trim(),
                      ),
                    );
              }
            },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF137FEC),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
      ),
      child: estado.estaCargando
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : const Text(
              'Enviar Enlace de Recuperación',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }

  // Widget para información adicional
  Widget _buildInformacionAdicional() {
    return Column(
      children: [
        const Divider(),
        
        const SizedBox(height: 20),
        
        Row(
          children: [
            const Icon(
              Icons.info_outline,
              size: 20,
              color: Color(0xFF137FEC),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Revisa tu carpeta de spam si no recibes el correo en unos minutos.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: [
            const Icon(
              Icons.security_outlined,
              size: 20,
              color: Color(0xFF137FEC),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'El enlace de recuperación expirará en 24 horas por seguridad.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Método para manejar cambios de estado
  void _manejarCambiosDeEstado(BuildContext context, AuthState estado) {
    if (estado is AuthEstadoRecuperacionIniciada) {
      // Mostrar confirmación
      _mostrarConfirmacion(context, estado.correo);
      
    } else if (estado is AuthEstadoError && estado.mensajeError != null) {
      // Mostrar error
      _mostrarError(context, estado.mensajeError!);
    }
  }

  // Método para mostrar confirmación
  void _mostrarConfirmacion(BuildContext context, String correo) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Correo Enviado'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.mark_email_read_outlined,
                size: 60,
                color: Color(0xFF137FEC),
              ),
              const SizedBox(height: 16),
              Text(
                'Hemos enviado un enlace de recuperación a:',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                correo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF137FEC),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Por favor revisa tu bandeja de entrada y sigue las instrucciones.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Volver al login
              },
              child: const Text('Entendido'),
            ),
          ],
        ),
      );
    });
  }

  // Método para mostrar error
  void _mostrarError(BuildContext context, String mensaje) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensaje),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    });
  }
}