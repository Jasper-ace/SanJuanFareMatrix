import 'package:go_router/go_router.dart';
import '../screens/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/main/main_screen.dart';
import '../screens/main/home_screen.dart';
import '../screens/main/fare_search_screen.dart';
import '../screens/main/fare_result_screen.dart';
import '../screens/main/profile_screen.dart';
import '../screens/main/settings_screen.dart';
import '../screens/main/search_history_screen.dart';
import '../screens/main/about_screen.dart';
import '../screens/main/qr_scanner_screen.dart';

class AppRouter {
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: '/splash',
      redirect: (context, state) {
        // Simplified routing - no auth checks to avoid network calls
        return null;
      },
      routes: [
        // Splash Screen
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashScreen(),
        ),

        // Auth Routes
        GoRoute(
          path: '/auth/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/auth/register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: '/auth/forgot-password',
          builder: (context, state) => const ForgotPasswordScreen(),
        ),

        // Main App Routes
        ShellRoute(
          builder: (context, state, child) => MainScreen(child: child),
          routes: [
            GoRoute(
              path: '/main/home',
              builder: (context, state) => const HomeScreen(),
            ),
            GoRoute(
              path: '/main/search',
              builder: (context, state) => const FareSearchScreen(),
            ),
            GoRoute(
              path: '/main/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
            GoRoute(
              path: '/main/settings',
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),

        // Other Routes
        GoRoute(
          path: '/fare-result',
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            return FareResultScreen(
              origin: extra?['origin'] ?? '',
              destination: extra?['destination'] ?? '',
              fareData: extra?['fareData'],
            );
          },
        ),
        GoRoute(
          path: '/search-history',
          builder: (context, state) => const SearchHistoryScreen(),
        ),
        GoRoute(
          path: '/about',
          builder: (context, state) => const AboutScreen(),
        ),
        GoRoute(
          path: '/qr-scanner',
          builder: (context, state) => const QRScannerScreen(),
        ),
      ],
    );
  }
}
