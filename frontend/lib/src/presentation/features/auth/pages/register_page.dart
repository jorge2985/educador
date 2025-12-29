// Página de registro de nuevos usuarios
// Permite crear una cuenta nueva en la aplicación

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../../../../core/utils/logger.dart';
import '../../../routes/route_constants.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text('Crear Cuenta'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocProvider(
        create: (context) => AuthBloc(
          authRepository: context.read(),
        ),
        child: const _RegisterPageContent(),
      ),
    );
  }
}

class _RegisterPageContent extends StatelessWidget {
  const _RegisterPageContent();

  @override
  Widget build(BuildContext context) {
    // Controladores para los campos del formulario
    final nombreController = TextEditingController();
    final correoController = TextEditingController();
    final contrasenaController = TextEditingController();
    final confirmarContrasenaController = TextEditingController();
    
    // Clave para el formulario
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
                const SizedBox(height: 20),
                
                // Título y descripción
                _buildEncabezado(),
                
                const SizedBox(height: 30),
                
                // Campo: Nombre completo
                _buildCampoNombre(nombreController),
                
                const SizedBox(height: 16),
                
                // Campo: Correo electrónico
                _buildCampoCorreo(correoController),
                
                const SizedBox(height: 16),
                
                // Campo: Contraseña
                _buildCampoContrasena(contrasenaController),
                
                const SizedBox(height: 16),
                
                // Campo: Confirmar contraseña
                _buildCampoConfirmarContrasena(confirmarContrasenaController),
                
                const SizedBox(height: 24),
                
                // Checkbox de términos y condiciones
                _buildCheckboxTerminos(),
                
                const SizedBox(height: 30),
                
                // Botón de registro
                _buildBotonRegistro(
                  context,
                  estado,
                  formKey,
                  nombreController,
                  correoController,
                  contrasenaController,
                  confirmarContrasenaController,
                ),
                
                const SizedBox(height: 20),
                
                // Enlace para iniciar sesión
                _buildEnlaceIniciarSesion(context),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget para el encabezado
  Widget _buildEncabezado() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Crea tu cuenta',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
        ),
        
        const SizedBox(height: 8),
        
        Text(
          'Comienza tu viaje de aprendizaje con EduPath',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  // Widget para campo de nombre
  Widget _buildCampoNombre(TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'Nombre completo',
        prefixIcon: const Icon(Icons.person_outline),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Por favor ingresa tu nombre';
        }
        if (value.length < 3) {
          return 'El nombre debe tener al menos 3 caracteres';
        }
        return null;
      },
      textInputAction: TextInputAction.next,
    );
  }

  // Widget para campo de correo
  Widget _buildCampoCorreo(TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'Correo electrónico',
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
      textInputAction: TextInputAction.next,
    );
  }

  // Widget para campo de contraseña
  Widget _buildCampoContrasena(TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'Contraseña',
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: const Icon(Icons.visibility_outlined),
          onPressed: () {
            // TODO: Implementar toggle de visibilidad
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      obscureText: true,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Por favor ingresa una contraseña';
        }
        if (value.length < 6) {
          return 'La contraseña debe tener al menos 6 caracteres';
        }
        return null;
      },
      textInputAction: TextInputAction.next,
    );
  }

  // Widget para campo de confirmar contraseña
  Widget _buildCampoConfirmarContrasena(TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'Confirmar contraseña',
        prefixIcon: const Icon(Icons.lock_reset_outlined),
        suffixIcon: IconButton(
          icon: const Icon(Icons.visibility_outlined),
          onPressed: () {
            // TODO: Implementar toggle de visibilidad
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      obscureText: true,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Por favor confirma tu contraseña';
        }
        // La comparación con la contraseña original se hará en el botón
        return null;
      },
      textInputAction: TextInputAction.done,
    );
  }

  // Widget para checkbox de términos
  Widget _buildCheckboxTerminos() {
    return Row(
      children: [
        Checkbox(
          value: true, // Por defecto checked
          onChanged: (value) {
            // TODO: Implementar lógica del checkbox
          },
          activeColor: const Color(0xFF137FEC),
        ),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
              children: [
                const TextSpan(text: 'Acepto los '),
                TextSpan(
                  text: 'Términos de Servicio',
                  style: const TextStyle(
                    color: Color(0xFF137FEC),
                    fontWeight: FontWeight.w500,
                  ),
                  // TODO: Implementar navegación
                ),
                const TextSpan(text: ' y '),
                TextSpan(
                  text: 'Política de Privacidad',
                  style: const TextStyle(
                    color: Color(0xFF137FEC),
                    fontWeight: FontWeight.w500,
                  ),
                  // TODO: Implementar navegación
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Widget para botón de registro
  Widget _buildBotonRegistro(
    BuildContext context,
    AuthState estado,
    GlobalKey<FormState> formKey,
    TextEditingController nombreController,
    TextEditingController correoController,
    TextEditingController contrasenaController,
    TextEditingController confirmarContrasenaController,
  ) {
    return ElevatedButton(
      onPressed: estado.estaCargando
          ? null
          : () {
              if (formKey.currentState!.validate()) {
                // Validar que las contraseñas coincidan
                if (contrasenaController.text !=
                    confirmarContrasenaController.text) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Las contraseñas no coinciden'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                // Disparar evento de registro
                context.read<AuthBloc>().add(
                      RegistrarUsuarioEvent(
                        nombreCompleto: nombreController.text.trim(),
                        correo: correoController.text.trim(),
                        contrasena: contrasenaController.text,
                        confirmarContrasena: confirmarContrasenaController.text,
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
              'Crear Cuenta',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }

  // Widget para enlace a iniciar sesión
  Widget _buildEnlaceIniciarSesion(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '¿Ya tienes cuenta?',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(width: 4),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          child: const Text(
            'Inicia sesión',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF137FEC),
            ),
          ),
        ),
      ],
    );
  }

  // Método para manejar cambios de estado
  void _manejarCambiosDeEstado(BuildContext context, AuthState estado) {
    if (estado is AuthEstadoRegistroExitoso) {
      // Registro exitoso - mostrar mensaje
      _mostrarRegistroExitoso(context, estado.correo);
      
    } else if (estado is AuthEstadoAutenticado) {
      // Autenticado después del registro - navegar al dashboard
      Logger.debug('Registro y autenticación exitosos');
      Navigator.of(context).pushReplacementNamed(RouteConstants.dashboard);
      
    } else if (estado is AuthEstadoError && estado.mensajeError != null) {
      // Mostrar error
      _mostrarError(context, estado.mensajeError!);
    }
  }

  // Método para mostrar registro exitoso
  void _mostrarRegistroExitoso(BuildContext context, String correo) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('¡Registro Exitoso!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_outline,
                size: 60,
                color: Colors.green,
              ),
              const SizedBox(height: 16),
              Text(
                'Tu cuenta ha sido creada exitosamente.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Correo: $correo',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Te hemos autenticado automáticamente.',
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
                // La navegación al dashboard se manejará en el listener
              },
              child: const Text('Continuar'),
            ),
          ],
        ),
      );
    });
  }

  // Método para mostrar errores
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
          duration: const Duration(seconds: 3),
        ),
      );
    });
  }
}