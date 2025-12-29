// Widget de formulario de autenticación reutilizable
// Contiene campos de email, contraseña y funcionalidades relacionadas

import 'package:flutter/material.dart';

class AuthForm extends StatefulWidget {
  final bool estaCargando;
  final Function(String, String, bool) onIniciarSesion;
  final VoidCallback onRegistrar;
  final VoidCallback onRecuperarContrasena;
  final String? errorMensaje;

  const AuthForm({
    super.key,
    required this.estaCargando,
    required this.onIniciarSesion,
    required this.onRegistrar,
    required this.onRecuperarContrasena,
    this.errorMensaje,
  });

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  // Controladores para los campos de texto
  final _correoController = TextEditingController();
  final _contrasenaController = TextEditingController();
  
  // Variables de estado
  bool _contrasenaVisible = false;
  bool _recordarSesion = false;
  
  // Clave para validar el formulario
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Limpiar controladores para evitar memory leaks
    _correoController.dispose();
    _contrasenaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Campo de correo electrónico
          _buildCampoCorreo(),
          
          const SizedBox(height: 16),
          
          // Campo de contraseña
          _buildCampoContrasena(),
          
          const SizedBox(height: 8),
          
          // Opciones adicionales (recordar sesión y recuperar contraseña)
          _buildOpcionesAdicionales(),
          
          const SizedBox(height: 24),
          
          // Botón de iniciar sesión
          _buildBotonIniciarSesion(),
          
          const SizedBox(height: 16),
          
          // Enlace para crear cuenta
          _buildEnlaceRegistro(),
        ],
      ),
    );
  }

  // Widget para el campo de correo electrónico
  Widget _buildCampoCorreo() {
    return TextFormField(
      controller: _correoController,
      decoration: InputDecoration(
        labelText: 'Correo electrónico',
        hintText: 'estudiante@ejemplo.com',
        prefixIcon: const Icon(Icons.email_outlined),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Por favor ingresa tu correo';
        }
        if (!value.contains('@') || !value.contains('.')) {
          return 'Ingresa un correo válido';
        }
        return null;
      },
      enabled: !widget.estaCargando,
    );
  }

  // Widget para el campo de contraseña
  Widget _buildCampoContrasena() {
    return TextFormField(
      controller: _contrasenaController,
      decoration: InputDecoration(
        labelText: 'Contraseña',
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: Icon(
            _contrasenaVisible
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
          onPressed: () {
            setState(() {
              _contrasenaVisible = !_contrasenaVisible;
            });
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      obscureText: !_contrasenaVisible,
      textInputAction: TextInputAction.done,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Por favor ingresa tu contraseña';
        }
        if (value.length < 6) {
          return 'La contraseña debe tener al menos 6 caracteres';
        }
        return null;
      },
      enabled: !widget.estaCargando,
      onFieldSubmitted: (_) {
        _procesarInicioSesion();
      },
    );
  }

  // Widget para opciones adicionales (recordar sesión y recuperar contraseña)
  Widget _buildOpcionesAdicionales() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Checkbox para recordar sesión
        Row(
          children: [
            Checkbox(
              value: _recordarSesion,
              onChanged: widget.estaCargando
                  ? null
                  : (value) {
                      setState(() {
                        _recordarSesion = value ?? false;
                      });
                    },
              activeColor: const Color(0xFF137FEC),
            ),
            Text(
              'Recordar sesión',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
        
        // Enlace para recuperar contraseña
        TextButton(
          onPressed: widget.estaCargando ? null : widget.onRecuperarContrasena,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
          ),
          child: Text(
            '¿Olvidaste tu contraseña?',
            style: TextStyle(
              fontSize: 14,
              color: const Color(0xFF137FEC),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // Widget para el botón de iniciar sesión
  Widget _buildBotonIniciarSesion() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: widget.estaCargando ? null : _procesarInicioSesion,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF137FEC),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: widget.estaCargando
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                'Iniciar Sesión',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  // Widget para el enlace de registro
  Widget _buildEnlaceRegistro() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '¿No tienes cuenta?',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(width: 4),
        TextButton(
          onPressed: widget.estaCargando ? null : widget.onRegistrar,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          child: const Text(
            'Regístrate',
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

  // Método para procesar el inicio de sesión
  void _procesarInicioSesion() {
    if (_formKey.currentState!.validate()) {
      // Ocultar teclado
      FocusScope.of(context).unfocus();
      
      // Llamar al callback con los datos del formulario
      widget.onIniciarSesion(
        _correoController.text.trim(),
        _contrasenaController.text,
        _recordarSesion,
      );
    }
  }
}