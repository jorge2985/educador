// Archivo que define todos los estados posibles del AuthBloc
// Los estados representan la situación actual de la autenticación

import 'package:equatable/equatable.dart';

// Estado base para autenticación
abstract class AuthState extends Equatable {
  final bool estaAutenticado;
  final String? mensajeError;
  final bool estaCargando;

  const AuthState({
    this.estaAutenticado = false,
    this.mensajeError,
    this.estaCargando = false,
  });

  @override
  List<Object?> get props => [estaAutenticado, mensajeError, estaCargando];
}

// Estado inicial - cuando la app acaba de iniciar
class AuthEstadoInicial extends AuthState {
  const AuthEstadoInicial() : super(estaAutenticado: false, estaCargando: true);
}

// Estado de carga - cuando se está procesando una operación
class AuthEstadoCargando extends AuthState {
  const AuthEstadoCargando() : super(estaCargando: true);
}

// Estado de autenticado exitosamente
class AuthEstadoAutenticado extends AuthState {
  final String nombreUsuario;
  final String correoUsuario;
  final String rolUsuario;
  final String? tokenAcceso;

  const AuthEstadoAutenticado({
    required this.nombreUsuario,
    required this.correoUsuario,
    required this.rolUsuario,
    this.tokenAcceso,
  }) : super(estaAutenticado: true, estaCargando: false);

  @override
  List<Object?> get props => [
        ...super.props,
        nombreUsuario,
        correoUsuario,
        rolUsuario,
        tokenAcceso,
      ];
}

// Estado de no autenticado (sesión cerrada)
class AuthEstadoNoAutenticado extends AuthState {
  const AuthEstadoNoAutenticado({String? mensaje})
      : super(
          estaAutenticado: false,
          mensajeError: mensaje,
          estaCargando: false,
        );
}

// Estado de error durante autenticación
class AuthEstadoError extends AuthState {
  final String codigoError;
  final String? sugerencia;

  const AuthEstadoError({
    required this.codigoError,
    String? mensajeError,
    this.sugerencia,
  }) : super(
          estaAutenticado: false,
          mensajeError: mensajeError,
          estaCargando: false,
        );

  // Métodos de fábrica para errores comunes
  factory AuthEstadoError.credencialesInvalidas() {
    return const AuthEstadoError(
      codigoError: 'CREDENCIALES_INVALIDAS',
      mensajeError: 'Correo o contraseña incorrectos',
      sugerencia: 'Verifica tus credenciales e intenta nuevamente',
    );
  }

  factory AuthEstadoError.correoEnUso() {
    return const AuthEstadoError(
      codigoError: 'CORREO_EN_USO',
      mensajeError: 'El correo electrónico ya está registrado',
      sugerencia: 'Intenta recuperar tu contraseña o usa otro correo',
    );
  }

  factory AuthEstadoError.conexion() {
    return const AuthEstadoError(
      codigoError: 'SIN_CONEXION',
      mensajeError: 'No hay conexión a internet',
      sugerencia: 'Verifica tu conexión e intenta nuevamente',
    );
  }

  factory AuthEstadoError.servidor() {
    return const AuthEstadoError(
      codigoError: 'ERROR_SERVIDOR',
      mensajeError: 'Error en el servidor',
      sugerencia: 'Intenta nuevamente en unos minutos',
    );
  }

  @override
  List<Object?> get props => [
        ...super.props,
        codigoError,
        sugerencia,
      ];
}

// Estado de registro exitoso
class AuthEstadoRegistroExitoso extends AuthState {
  final String correo;

  const AuthEstadoRegistroExitoso({required this.correo})
      : super(estaAutenticado: false, estaCargando: false);

  @override
  List<Object?> get props => [...super.props, correo];
}

// Estado de recuperación de contraseña iniciada
class AuthEstadoRecuperacionIniciada extends AuthState {
  final String correo;

  const AuthEstadoRecuperacionIniciada({required this.correo})
      : super(estaCargando: false);

  @override
  List<Object?> get props => [...super.props, correo];
}

// Estado de sesión expirada
class AuthEstadoSesionExpirada extends AuthState {
  const AuthEstadoSesionExpirada()
      : super(
          estaAutenticado: false,
          mensajeError: 'Tu sesión ha expirado',
          estaCargando: false,
        );
}

// Estado de verificación de email pendiente
class AuthEstadoVerificacionPendiente extends AuthState {
  final String correo;

  const AuthEstadoVerificacionPendiente({required this.correo})
      : super(
          estaAutenticado: false,
          mensajeError: 'Por favor verifica tu correo electrónico',
        );

  @override
  List<Object?> get props => [...super.props, correo];
}