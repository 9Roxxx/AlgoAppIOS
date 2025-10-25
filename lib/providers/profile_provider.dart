import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/profile.dart';
import '../models/transaction.dart';
import '../services/api_service.dart';

class ProfileProvider extends ChangeNotifier {
  final ApiService _apiService;

  User? _user;
  Profile? _profile;
  List<Transaction> _transactions = [];
  bool _isLoading = false;
  String? _errorMessage;
  int _currentPage = 1;
  bool _hasMore = true;

  ProfileProvider(this._apiService);

  User? get user => _user;
  Profile? get profile => _profile;
  int? get balance => _profile?.balance;
  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasMore => _hasMore;

  Future<void> loadProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.getProfile();
      _user = response.user;
      _profile = response.profile;
      _errorMessage = null;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = 'Ошибка загрузки профиля';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadBalance() async {
    try {
      final balance = await _apiService.getBalance();
      if (_profile != null) {
        _profile = Profile(
          balance: balance,
          dateOfBirth: _profile!.dateOfBirth,
          phone: _profile!.phone,
          avatarUrl: _profile!.avatarUrl,
          groupName: _profile!.groupName,
          role: _profile!.role,
          createdAt: _profile!.createdAt,
        );
        notifyListeners();
      }
    } catch (e) {
      // Silently fail for balance updates
    }
  }

  Future<void> loadTransactions({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _transactions = [];
      _hasMore = true;
    }

    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    if (refresh) {
      _errorMessage = null;
    }
    notifyListeners();

    try {
      final response = await _apiService.getTransactions(page: _currentPage);
      
      if (refresh) {
        _transactions = response.results;
      } else {
        _transactions.addAll(response.results);
      }
      
      _hasMore = response.next != null;
      _currentPage++;
      _errorMessage = null;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = 'Ошибка загрузки транзакций';
    }

    _isLoading = false;
    notifyListeners();
  }

  void updateBalance(int newBalance) {
    if (_profile != null) {
      _profile = Profile(
        balance: newBalance,
        dateOfBirth: _profile!.dateOfBirth,
        phone: _profile!.phone,
        avatarUrl: _profile!.avatarUrl,
        groupName: _profile!.groupName,
        role: _profile!.role,
        createdAt: _profile!.createdAt,
      );
      notifyListeners();
    }
  }
}

