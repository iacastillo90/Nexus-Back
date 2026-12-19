import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_error.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

/// ☁️ **Fuente de Datos Remota de Autenticación**
///
/// Gestiona la comunicación HTTP con el backend para endpoints de Auth.
///
/// **Responsabilidades:**
/// - Login, Registro, Logout.
/// - Obtener perfil actual (/me).
/// - Manejo de errores HTTP (401, 404, 500).
///
/// **Referencias:**
/// - Backend: `src/routes/auth.routes.js`
class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  /// 🔑 **Iniciar Sesión**
  ///
  /// Envía credenciales para obtener tokens.
  ///
  /// **Parámetros:**
  /// - [email]: Correo del usuario.
  /// - [password]: Contraseña en texto plano (se envía por HTTPS).
  ///
  /// **Retorno:**
  /// [AuthResponseModel] con tokens y usuario.
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 📝 **Registrar Usuario**
  ///
  /// Crea una nueva cuenta en Nexus.
  Future<AuthResponseModel> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        ApiConstants.register,
        data: {
          'username': username,
          'email': email,
          'password': password,
          // La pantalla de registro no deja seguir sin marcar la casilla.
          'acceptTerms': true,
        },
      );

      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 👤 **Obtener Usuario Actual**
  ///
  /// Recupera los datos del usuario dueño del token actual.
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await dio.get(ApiConstants.me);
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 🚪 **Cerrar Sesión**
  ///
  /// Revoca el refresh token de este dispositivo en el servidor.
  Future<void> logout(String refreshToken) async {
    try {
      await dio.post(ApiConstants.logout, data: {'refreshToken': refreshToken});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException error) => ApiException.fromDio(error);
}
