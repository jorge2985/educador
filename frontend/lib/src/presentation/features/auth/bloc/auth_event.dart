// Archivo que define todos los eventos posibles del AuthBloc
// Los eventos son las acciones que el usuario puede realizar relacionadas con autenticación

import 'package:equatable/equatable.dart';

// Evento base para autenticación
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

// Evento para iniciar sesión con email y contraseña
class IniciarSesionEvent extends AuthEvent {
  final String correo;
  final String contrasena;
  final bool recordarSesion;

  const IniciarSesionEvent({
    required this.correo,
    required this.contrasena,
    this.recordarSesion = false,
  });

  @override
  List<Object> get props => [correo, contrasena, recordarSesion];

  @override
  String toString() => 'IniciarSesionEvent(correo: $correo)';
}

// Evento para registrar un nuevo usuario
class RegistrarUsuarioEvent extends AuthEvent {
  final String nombreCompleto;
  final String correo;
  final String contrasena;
  final String confirmarContrasena;

  const RegistrarUsuarioEvent({
    required this.nombreCompleto,
    required this.correo,
    required this.contrasena,
    required this.confirmarContrasena,
  });

  @override
  List<Object> get props => [
        nombreCompleto,
        correo,
        contrasena,
        confirmarContrasena,
      ];

  @override
  String toString() => 'RegistrarUsuarioEvent(correo: $correo)';
}

// Evento para cerrar sesión
class CerrarSesionEvent extends AuthEvent {
  const CerrarSesionEvent();

  @override
  String toString() => 'CerrarSesionEvent()';
}

// Evento para recuperar contraseña
class RecuperarContrasenaEvent extends AuthEvent {
  final String correo;

  const RecuperarContrasenaEvent({required this.correo});

  @override
  List<Object> get props => [correo];

  @override
  String toString() => 'RecuperarContrasenaEvent(correo: $correo)';
}

// Evento para verificar si hay una sesión activa al iniciar la app
class VerificarSesionEvent extends AuthEvent {
  const VerificarSesionEvent();

  @override
  String toString() => 'VerificarSesionEvent()';
}

// Evento para actualizar perfil de usuario
class ActualizarPerfilEvent extends AuthEvent {
  final String nombreCompleto;
  final String? avatarUrl;

  const ActualizarPerfilEvent({
    required this.nombreCompleto,
    this.avatarUrl,
  });

  @override
  List<Object> get props => [
        nombreCompleto,
        avatarUrl ?? '',
      ];

  @override
  String toString() => 'ActualizarPerfilEvent(nombre: $nombreCompleto)';
}

// Evento para cambiar contraseña
class CambiarContrasenaEvent extends AuthEvent {
  final String contrasenaActual;
  final String nuevaContrasena;
  final String confirmarContrasena;

  const CambiarContrasenaEvent({
    required this.contrasenaActual,
    required this.nuevaContrasena,
    required this.confirmarContrasena,
  });

  @override
  List<Object> get props => [
        contrasenaActual,
        nuevaContrasena,
        confirmarContrasena,
      ];

  @override
  String toString() => 'CambiarContrasenaEvent()';
}

// Evento para iniciar sesión con Google
class IniciarSesionConGoogleEvent extends AuthEvent {
  const IniciarSesionConGoogleEvent();

  @override
  String toString() => 'IniciarSesionConGoogleEvent()';
}

// Evento para iniciar sesión con Apple
class IniciarSesionConAppleEvent extends AuthEvent {
  const IniciarSesionConAppleEvent();

  @override
  String toString() => 'IniciarSesionConAppleEvent()';
}

// Evento para refrescar token de autenticación
class RefrescarTokenEvent extends AuthEvent {
  const RefrescarTokenEvent();

  @override
  String toString() => 'RefrescarTokenEvent()';
}