import 'api_service.dart';
import '../models/user.dart';
import '../models/profile.dart';

class AuthService {
  final ApiService _apiService;

  AuthService(this._apiService);

  Future<AuthResult> login(String username, String password) async {
    try {
      final response = await _apiService.login(username, password);
      return AuthResult(
        success: true,
        user: response.user,
        profile: response.profile,
      );
    } on ApiException catch (e) {
      return AuthResult(
        success: false,
        errorMessage: e.message,
      );
    } catch (e) {
      return AuthResult(
        success: false,
        errorMessage: 'Ошибка подключения: ${e.toString()}',
      );
    }
  }

  Future<void> logout() async {
    await _apiService.logout();
  }

  Future<bool> checkAuth() async {
    await _apiService.init();
    return _apiService.isAuthenticated;
  }
}

class AuthResult {
  final bool success;
  final User? user;
  final Profile? profile;
  final String? errorMessage;

  AuthResult({
    required this.success,
    this.user,
    this.profile,
    this.errorMessage,
  });
}

