import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:kumes_kontolu/theme/app_theme.dart';
import 'package:kumes_kontolu/utils/app_strings.dart';
import 'package:kumes_kontolu/services/session_service.dart';
import 'package:kumes_kontolu/services/ai_service.dart';
import 'package:kumes_kontolu/services/ai_service_factory.dart';

import 'package:kumes_kontolu/screens/login_screen.dart';
import 'package:kumes_kontolu/screens/main_shell.dart';
import 'package:kumes_kontolu/screens/home_screen.dart';
import 'package:kumes_kontolu/screens/scan_screen.dart';
import 'package:kumes_kontolu/screens/result_screen.dart';
import 'package:kumes_kontolu/screens/report_screen.dart';
import 'package:kumes_kontolu/screens/profile_screen.dart';
import 'package:kumes_kontolu/screens/history_placeholder_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SessionService()),
        Provider<AiService>(create: (_) => AiServiceFactory.create()),
      ],
      child: MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      initialLocation: '/login',
      routes: [
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => const LoginScreen(),
        ),
        ShellRoute(
          builder: (context, state, child) {
            return MainShell(child: child);
          },
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: HomeScreen()),
            ),
            GoRoute(
              path: '/scan',
              name: 'scan',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: ScanScreen()),
            ),
            GoRoute(
              path: '/history',
              name: 'history',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: HistoryPlaceholderScreen()),
            ),
            GoRoute(
              path: '/profile',
              name: 'profile',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: ProfileScreen()),
            ),
          ],
        ),
        GoRoute(
          path: '/result',
          name: 'result',
          builder: (context, state) => ResultScreen(
            predictionResult: state.extra as Map<String, dynamic>,
          ),
        ),
        GoRoute(
          path: '/report',
          name: 'report',
          builder: (context, state) => ReportScreen(
            predictionResult: state.extra as Map<String, dynamic>,
          ),
        ),
      ],
      redirect: (context, state) {
        final isLoggedIn = context.read<SessionService>().isLoggedIn;
        final isGoingToLogin = state.matchedLocation == '/login';

        if (!isLoggedIn && !isGoingToLogin) {
          return '/login';
        }
        if (isLoggedIn && isGoingToLogin) {
          return '/home';
        }
        return null;
      },
      refreshListenable: GoRouterRefreshStream(
        context.read<SessionService>().stream,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      theme: AppTheme.lightTheme,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
