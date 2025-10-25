import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/profile.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;
  
  User? _user;
  Profile? _profile;
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _errorMessage;

  AuthProvider({required AuthService authService})
      : _authService = authService {
    _checkAuth();
  }

  User? get user => _user;
  Profile? get profile => _profile;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> _checkAuth() async {
    _isLoading = true;
    notifyListeners();

    _isAuthenticated = await _authService.checkAuth();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _authService.login(username, password);

    if (result.success) {
      _user = result.user;
      _profile = result.profile;
      _isAuthenticated = true;
      _errorMessage = null;
    } else {
      _errorMessage = result.errorMessage;
      _isAuthenticated = false;
    }

    _isLoading = false;
    notifyListeners();

    return result.success;
  }

  Future<void> logout() async {
    await _authService.logout();
    _user = null;
    _profile = null;
    _isAuthenticated = false;
    _errorMessage = null;
    notifyListeners();
  }

  void updateProfile(Profile profile) {
    _profile = profile;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

