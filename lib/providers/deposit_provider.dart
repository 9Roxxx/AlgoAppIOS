import 'package:flutter/foundation.dart';
import '../models/deposit.dart';
import '../services/api_service.dart';

class DepositProvider extends ChangeNotifier {
  final ApiService _apiService;

  List<Deposit> _deposits = [];
  bool _isLoading = false;
  bool _isCreating = false;
  bool _isClosing = false;
  String? _errorMessage;

  DepositProvider(this._apiService);

  List<Deposit> get deposits => _deposits;
  List<Deposit> get activeDeposits =>
      _deposits.where((d) => d.isActive).toList();
  List<Deposit> get closedDeposits =>
      _deposits.where((d) => d.isClosed).toList();
  bool get isLoading => _isLoading;
  bool get isCreating => _isCreating;
  bool get isClosing => _isClosing;
  String? get errorMessage => _errorMessage;

  Future<void> loadDeposits() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.getDeposits();
      _deposits = response.results;
      _errorMessage = null;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = 'Ошибка загрузки вкладов';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<DepositResult> createDeposit(int amount, int termMonths) async {
    _isCreating = true;
    notifyListeners();

    try {
      final deposit = await _apiService.createDeposit(amount, termMonths);
      _deposits.insert(0, deposit);
      _isCreating = false;
      notifyListeners();

      return DepositResult(
        success: true,
        message: 'Вклад успешно создан',
        deposit: deposit,
      );
    } on ApiException catch (e) {
      _isCreating = false;
      notifyListeners();

      return DepositResult(
        success: false,
        message: e.message,
      );
    } catch (e) {
      _isCreating = false;
      notifyListeners();

      return DepositResult(
        success: false,
        message: 'Ошибка создания вклада',
      );
    }
  }

  Future<CloseResult> closeDeposit(int depositId) async {
    _isClosing = true;
    notifyListeners();

    try {
      final response = await _apiService.closeDeposit(depositId);
      
      // Обновляем вклад в списке
      final index = _deposits.indexWhere((d) => d.id == depositId);
      if (index != -1) {
        _deposits[index] = response.deposit;
      }

      _isClosing = false;
      notifyListeners();

      return CloseResult(
        success: true,
        message: response.message,
        newBalance: response.newBalance,
      );
    } on ApiException catch (e) {
      _isClosing = false;
      notifyListeners();

      return CloseResult(
        success: false,
        message: e.message,
      );
    } catch (e) {
      _isClosing = false;
      notifyListeners();

      return CloseResult(
        success: false,
        message: 'Ошибка закрытия вклада',
      );
    }
  }

  int calculateProfit(int amount, int termMonths) {
    // 30% годовых
    const double annualRate = 0.30;
    final double monthlyRate = annualRate / 12;
    return (amount * monthlyRate * termMonths).round();
  }
}

class DepositResult {
  final bool success;
  final String message;
  final Deposit? deposit;

  DepositResult({
    required this.success,
    required this.message,
    this.deposit,
  });
}

class CloseResult {
  final bool success;
  final String message;
  final int? newBalance;

  CloseResult({
    required this.success,
    required this.message,
    this.newBalance,
  });
}

