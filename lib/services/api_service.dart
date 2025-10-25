import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';
import '../models/user.dart';
import '../models/profile.dart';
import '../models/product.dart';
import '../models/transaction.dart';
import '../models/deposit.dart';
import '../models/ai_message.dart';

class ApiService {
  final String baseUrl;
  String? _token;

  ApiService({required this.baseUrl});

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(AppConfig.tokenKey);
  }

  Future<void> setToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConfig.tokenKey, token);
  }

  Future<void> clearToken() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConfig.tokenKey);
  }

  String? get token => _token;
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;

  Map<String, String> get headers {
    final Map<String, String> defaultHeaders = {
      'Content-Type': 'application/json',
    };
    
    if (_token != null && _token!.isNotEmpty) {
      defaultHeaders['Authorization'] = 'Token $_token';
    }
    
    return defaultHeaders;
  }

  Future<Map<String, dynamic>> _handleResponse(http.Response response) async {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) {
        return {};
      }
      return json.decode(utf8.decode(response.bodyBytes));
    } else {
      final errorBody = response.body.isNotEmpty 
          ? json.decode(utf8.decode(response.bodyBytes))
          : {};
      
      String errorMessage = 'Ошибка ${response.statusCode}';
      
      if (errorBody.containsKey('error')) {
        errorMessage = errorBody['error'];
      } else if (errorBody.containsKey('detail')) {
        errorMessage = errorBody['detail'];
      } else if (errorBody.containsKey('message')) {
        errorMessage = errorBody['message'];
      }
      
      throw ApiException(
        message: errorMessage,
        statusCode: response.statusCode,
      );
    }
  }

  // Auth endpoints
  Future<LoginResponse> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConfig.loginEndpoint}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'username': username,
        'password': password,
      }),
    );

    final data = await _handleResponse(response);
    await setToken(data['token']);
    
    return LoginResponse(
      token: data['token'],
      user: User.fromJson(data['user']),
      profile: Profile.fromJson(data['profile']),
    );
  }

  Future<void> logout() async {
    try {
      await http.post(
        Uri.parse('$baseUrl${AppConfig.logoutEndpoint}'),
        headers: headers,
      );
    } finally {
      await clearToken();
    }
  }

  // Profile endpoints
  Future<ProfileResponse> getProfile() async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConfig.profileEndpoint}'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return ProfileResponse.fromJson(data);
  }

  Future<int> getBalance() async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConfig.balanceEndpoint}'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return data['balance'] as int;
  }

  Future<PaginatedResponse<Transaction>> getTransactions({int page = 1}) async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConfig.transactionsEndpoint}?page=$page'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return PaginatedResponse<Transaction>.fromJson(
      data,
      (json) => Transaction.fromJson(json),
    );
  }

  // Shop endpoints
  Future<List<ProductCategory>> getCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConfig.categoriesEndpoint}'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return (data as List)
        .map((item) => ProductCategory.fromJson(item))
        .toList();
  }

  Future<PaginatedResponse<Product>> getProducts({
    int? categoryId,
    int page = 1,
  }) async {
    String url = '$baseUrl${AppConfig.productsEndpoint}?page=$page';
    if (categoryId != null) {
      url += '&category=$categoryId';
    }

    final response = await http.get(
      Uri.parse(url),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return PaginatedResponse<Product>.fromJson(
      data,
      (json) => Product.fromJson(json),
    );
  }

  Future<PurchaseResponse> purchaseProduct(int productId, int quantity) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConfig.purchaseEndpoint}'),
      headers: headers,
      body: json.encode({
        'product_id': productId,
        'quantity': quantity,
      }),
    );

    final data = await _handleResponse(response);
    return PurchaseResponse.fromJson(data);
  }

  // Deposits endpoints
  Future<PaginatedResponse<Deposit>> getDeposits({int page = 1}) async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConfig.depositsEndpoint}?page=$page'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return PaginatedResponse<Deposit>.fromJson(
      data,
      (json) => Deposit.fromJson(json),
    );
  }

  Future<Deposit> createDeposit(int amount, int termMonths) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConfig.depositsEndpoint}'),
      headers: headers,
      body: json.encode({
        'amount': amount,
        'term_months': termMonths,
      }),
    );

    final data = await _handleResponse(response);
    return Deposit.fromJson(data);
  }

  Future<CloseDepositResponse> closeDeposit(int depositId) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConfig.depositsEndpoint}$depositId/close/'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return CloseDepositResponse.fromJson(data);
  }

  // AI endpoints
  Future<AISubscriptionResponse> getAISubscription() async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConfig.aiSubscriptionEndpoint}'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return AISubscriptionResponse.fromJson(data);
  }

  Future<PurchaseAIResponse> purchaseAISubscription() async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConfig.aiPurchaseEndpoint}'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return PurchaseAIResponse.fromJson(data);
  }

  Future<AIChatResponse> sendAIMessage(String message) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConfig.aiChatEndpoint}'),
      headers: headers,
      body: json.encode({'message': message}),
    );

    final data = await _handleResponse(response);
    return AIChatResponse.fromJson(data);
  }

  Future<List<AIMessage>> getAIChatHistory({int limit = 50}) async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConfig.aiHistoryEndpoint}?limit=$limit'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    final messages = (data['messages'] as List)
        .map((item) => AIMessage.fromJson(item))
        .toList();
    return messages;
  }

  // Leaderboard
  Future<List<LeaderboardItem>> getLeaderboard({int limit = 100}) async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConfig.leaderboardEndpoint}?limit=$limit'),
      headers: headers,
    );

    final data = await _handleResponse(response);
    return (data as List)
        .map((item) => LeaderboardItem.fromJson(item))
        .toList();
  }
}

// Response models
class LoginResponse {
  final String token;
  final User user;
  final Profile profile;

  LoginResponse({
    required this.token,
    required this.user,
    required this.profile,
  });
}

class ProfileResponse {
  final User user;
  final Profile profile;

  ProfileResponse({
    required this.user,
    required this.profile,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      user: User.fromJson(json['user'] ?? json),
      profile: Profile.fromJson(json),
    );
  }
}

class PaginatedResponse<T> {
  final int count;
  final String? next;
  final String? previous;
  final List<T> results;

  PaginatedResponse({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return PaginatedResponse(
      count: json['count'] as int,
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List)
          .map((item) => fromJsonT(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class PurchaseResponse {
  final bool success;
  final String message;
  final int newBalance;
  final int? transactionId;

  PurchaseResponse({
    required this.success,
    required this.message,
    required this.newBalance,
    this.transactionId,
  });

  factory PurchaseResponse.fromJson(Map<String, dynamic> json) {
    return PurchaseResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      newBalance: json['new_balance'] as int,
      transactionId: json['transaction_id'] as int?,
    );
  }
}

class CloseDepositResponse {
  final String message;
  final Deposit deposit;
  final int newBalance;

  CloseDepositResponse({
    required this.message,
    required this.deposit,
    required this.newBalance,
  });

  factory CloseDepositResponse.fromJson(Map<String, dynamic> json) {
    return CloseDepositResponse(
      message: json['message'] as String,
      deposit: Deposit.fromJson(json['deposit']),
      newBalance: json['new_balance'] as int,
    );
  }
}

class AISubscriptionResponse {
  final bool hasSubscription;
  final String? expiresAt;
  final AISubscription? subscription;
  final int? cost;
  final String? message;

  AISubscriptionResponse({
    required this.hasSubscription,
    this.expiresAt,
    this.subscription,
    this.cost,
    this.message,
  });

  factory AISubscriptionResponse.fromJson(Map<String, dynamic> json) {
    return AISubscriptionResponse(
      hasSubscription: json['has_subscription'] as bool,
      expiresAt: json['expires_at'] as String?,
      subscription: json['subscription'] != null
          ? AISubscription.fromJson(json['subscription'])
          : null,
      cost: json['cost'] as int?,
      message: json['message'] as String?,
    );
  }
}

class PurchaseAIResponse {
  final bool success;
  final String message;
  final int newBalance;
  final AISubscription subscription;

  PurchaseAIResponse({
    required this.success,
    required this.message,
    required this.newBalance,
    required this.subscription,
  });

  factory PurchaseAIResponse.fromJson(Map<String, dynamic> json) {
    return PurchaseAIResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      newBalance: json['new_balance'] as int,
      subscription: AISubscription.fromJson(json['subscription']),
    );
  }
}

class AIChatResponse {
  final bool success;
  final String response;
  final int messageId;

  AIChatResponse({
    required this.success,
    required this.response,
    required this.messageId,
  });

  factory AIChatResponse.fromJson(Map<String, dynamic> json) {
    return AIChatResponse(
      success: json['success'] as bool,
      response: json['response'] as String,
      messageId: json['message_id'] as int,
    );
  }
}

class LeaderboardItem {
  final int rank;
  final int userId;
  final String username;
  final String fullName;
  final int balance;
  final String? avatarUrl;
  final bool isCurrentUser;

  LeaderboardItem({
    required this.rank,
    required this.userId,
    required this.username,
    required this.fullName,
    required this.balance,
    this.avatarUrl,
    required this.isCurrentUser,
  });

  factory LeaderboardItem.fromJson(Map<String, dynamic> json) {
    return LeaderboardItem(
      rank: json['rank'] as int,
      userId: json['user_id'] as int,
      username: json['username'] as String,
      fullName: json['full_name'] as String,
      balance: json['balance'] as int,
      avatarUrl: json['avatar_url'] as String?,
      isCurrentUser: json['is_current_user'] as bool,
    );
  }
}

class ApiException implements Exception {
  final String message;
  final int statusCode;

  ApiException({
    required this.message,
    required this.statusCode,
  });

  @override
  String toString() => message;
}

