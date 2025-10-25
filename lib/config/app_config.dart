class AppConfig {
  static const String apiBaseUrl = 'https://algoritmika25.store/api/';
  static const String appName = 'Астрокоины';
  static const String appVersion = '1.0.0';
  
  // API endpoints
  static const String loginEndpoint = 'auth/login/';
  static const String logoutEndpoint = 'auth/logout/';
  static const String profileEndpoint = 'profile/';
  static const String balanceEndpoint = 'profile/balance/';
  static const String transactionsEndpoint = 'transactions/';
  static const String categoriesEndpoint = 'shop/categories/';
  static const String productsEndpoint = 'shop/products/';
  static const String purchaseEndpoint = 'shop/purchase/';
  static const String depositsEndpoint = 'deposits/';
  static const String leaderboardEndpoint = 'leaderboard/';
  static const String aiSubscriptionEndpoint = 'ai/subscription/';
  static const String aiPurchaseEndpoint = 'ai/purchase/';
  static const String aiChatEndpoint = 'ai/chat/';
  static const String aiHistoryEndpoint = 'ai/history/';
  
  // Storage keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const int itemsPerPage = 20;
  
  // AI Config
  static const int aiSubscriptionCost = 2;
  static const int aiSubscriptionHours = 24;
}

