import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'services/auth_service.dart';
import 'services/api_service.dart';
import 'providers/auth_provider.dart';
import 'providers/profile_provider.dart';
import 'providers/shop_provider.dart';
import 'providers/deposit_provider.dart';
import 'providers/ai_provider.dart';
import 'router/app_router.dart';

void main() {
  runApp(const AstrocoinsApp());
}

class AstrocoinsApp extends StatelessWidget {
  const AstrocoinsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ApiService>(
          create: (_) => ApiService(baseUrl: AppConfig.apiBaseUrl),
        ),
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(
            authService: AuthService(context.read<ApiService>()),
          ),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ProfileProvider>(
          create: (context) => ProfileProvider(context.read<ApiService>()),
          update: (context, auth, previous) =>
              previous ?? ProfileProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ShopProvider>(
          create: (context) => ShopProvider(context.read<ApiService>()),
          update: (context, auth, previous) =>
              previous ?? ShopProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProxyProvider<AuthProvider, DepositProvider>(
          create: (context) => DepositProvider(context.read<ApiService>()),
          update: (context, auth, previous) =>
              previous ?? DepositProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProxyProvider<AuthProvider, AIProvider>(
          create: (context) => AIProvider(context.read<ApiService>()),
          update: (context, auth, previous) =>
              previous ?? AIProvider(context.read<ApiService>()),
        ),
      ],
      child: Builder(
        builder: (context) {
          final router = AppRouter(context.read<AuthProvider>()).router;
          
          return MaterialApp.router(
            title: 'Астрокоины',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF6C63FF),
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              appBarTheme: const AppBarTheme(
                centerTitle: true,
                elevation: 0,
              ),
            ),
            routerConfig: router,
          );
        },
      ),
    );
  }
}

