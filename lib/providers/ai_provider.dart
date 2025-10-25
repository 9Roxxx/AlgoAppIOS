import 'package:flutter/foundation.dart';
import '../models/ai_message.dart';
import '../services/api_service.dart';
import '../config/app_config.dart';

class AIProvider extends ChangeNotifier {
  final ApiService _apiService;

  List<AIMessage> _messages = [];
  AISubscription? _subscription;
  bool _hasSubscription = false;
  bool _isLoading = false;
  bool _isSending = false;
  bool _isPurchasing = false;
  String? _errorMessage;

  AIProvider(this._apiService);

  List<AIMessage> get messages => _messages;
  AISubscription? get subscription => _subscription;
  bool get hasSubscription => _hasSubscription;
  bool get isLoading => _isLoading;
  bool get isSending => _isSending;
  bool get isPurchasing => _isPurchasing;
  String? get errorMessage => _errorMessage;
  int get subscriptionCost => AppConfig.aiSubscriptionCost;

  Future<void> checkSubscription() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.getAISubscription();
      _hasSubscription = response.hasSubscription;
      _subscription = response.subscription;
      _errorMessage = null;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _hasSubscription = false;
    } catch (e) {
      _errorMessage = 'Ошибка проверки подписки';
      _hasSubscription = false;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadHistory() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _messages = await _apiService.getAIChatHistory();
      _errorMessage = null;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = 'Ошибка загрузки истории';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<AIResult> sendMessage(String text) async {
    if (text.trim().isEmpty) {
      return AIResult(
        success: false,
        message: 'Сообщение не может быть пустым',
      );
    }

    // Добавляем сообщение пользователя сразу
    final userMessage = AIMessage(
      role: 'user',
      content: text,
      timestamp: DateTime.now().toIso8601String(),
    );
    _messages.add(userMessage);
    
    _isSending = true;
    notifyListeners();

    try {
      final response = await _apiService.sendAIMessage(text);

      // Добавляем ответ AI
      final aiMessage = AIMessage(
        id: response.messageId,
        role: 'assistant',
        content: response.response,
        timestamp: DateTime.now().toIso8601String(),
      );
      _messages.add(aiMessage);

      _isSending = false;
      notifyListeners();

      return AIResult(
        success: true,
        message: 'Сообщение отправлено',
      );
    } on ApiException catch (e) {
      // Удаляем сообщение пользователя при ошибке
      _messages.removeLast();
      
      _isSending = false;
      notifyListeners();

      return AIResult(
        success: false,
        message: e.message,
      );
    } catch (e) {
      // Удаляем сообщение пользователя при ошибке
      _messages.removeLast();
      
      _isSending = false;
      notifyListeners();

      return AIResult(
        success: false,
        message: 'Ошибка отправки сообщения',
      );
    }
  }

  Future<PurchaseResult> purchaseSubscription() async {
    _isPurchasing = true;
    notifyListeners();

    try {
      final response = await _apiService.purchaseAISubscription();
      _hasSubscription = true;
      _subscription = response.subscription;

      _isPurchasing = false;
      notifyListeners();

      return PurchaseResult(
        success: true,
        message: response.message,
        newBalance: response.newBalance,
      );
    } on ApiException catch (e) {
      _isPurchasing = false;
      notifyListeners();

      return PurchaseResult(
        success: false,
        message: e.message,
      );
    } catch (e) {
      _isPurchasing = false;
      notifyListeners();

      return PurchaseResult(
        success: false,
        message: 'Ошибка покупки подписки',
      );
    }
  }

  void clearMessages() {
    _messages = [];
    notifyListeners();
  }
}

class AIResult {
  final bool success;
  final String message;

  AIResult({
    required this.success,
    required this.message,
  });
}

class PurchaseResult {
  final bool success;
  final String message;
  final int? newBalance;

  PurchaseResult({
    required this.success,
    required this.message,
    this.newBalance,
  });
}

