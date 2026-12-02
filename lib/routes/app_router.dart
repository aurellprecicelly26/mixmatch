import 'package:material_ui/material_ui.dart';

import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/favorites/favorites_screen.dart';
import '../presentation/screens/history/outfit_history_screen.dart';
import '../presentation/screens/main_shell.dart';
import '../presentation/screens/recommendation/recommendation_screen.dart';
import '../presentation/screens/splash/splash_screen.dart';

/// Daftar nama rute navigasi MixMatch.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String main = '/main';
  static const String recommendation = '/recommendation';
  static const String favorites = '/favorites';
  static const String history = '/history';
}

/// Pengaturan routing terpusat untuk semua halaman awal MixMatch.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute<void>(builder: (_) => const SplashScreen());
      case AppRoutes.login:
        return MaterialPageRoute<void>(builder: (_) => const LoginScreen());
      case AppRoutes.main:
        return MaterialPageRoute<void>(builder: (_) => const MainShell());
      case AppRoutes.recommendation:
        return MaterialPageRoute<void>(
          builder: (_) => const RecommendationScreen(),
        );
      case AppRoutes.favorites:
        return MaterialPageRoute<void>(builder: (_) => const FavoritesScreen());
      case AppRoutes.history:
        return MaterialPageRoute<void>(
          builder: (_) => const OutfitHistoryScreen(),
        );
      default:
        return MaterialPageRoute<void>(builder: (_) => const SplashScreen());
    }
  }
}
