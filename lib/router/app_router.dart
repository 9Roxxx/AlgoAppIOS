import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/shop_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/deposits_screen.dart';
import '../screens/ai_chat_screen.dart';
import '../screens/transactions_screen.dart';
import '../screens/leaderboard_screen.dart';
import '../screens/main_screen.dart';

class AppRouter {
  final AuthProvider authProvider;

  AppRouter(this.authProvider);

  late final GoRouter router = GoRouter(
    initialLocation: '/splash',
    refreshListenable: authProvider,
    redirect: (context, state) {
      final isAuthenticated = authProvider.isAuthenticated;
      final isLoading = authProvider.isLoading;
      
      final isSplash = state.matchedLocation == '/splash';
      final isLogin = state.matchedLocation == '/login';

      // Показываем splash во время загрузки
      if (isLoading && !isSplash) {
        return '/splash';
      }

      // Если пользователь не авторизован и пытается зайти на защищенные страницы
      if (!isAuthenticated && !isLogin && !isSplash) {
        return '/login';
      }

      // Если пользователь авторизован и на странице входа
      if (isAuthenticated && (isLogin || isSplash)) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const MainScreen(),
        routes: [
          GoRoute(
            path: 'transactions',
            builder: (context, state) => const TransactionsScreen(),
          ),
          GoRoute(
            path: 'leaderboard',
            builder: (context, state) => const LeaderboardScreen(),
          ),
        ],
      ),
    ],
  );
}

