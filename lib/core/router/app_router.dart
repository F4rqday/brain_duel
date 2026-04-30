import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/blocs/auth/auth_bloc.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/lobby/lobby_screen.dart';
import '../../presentation/screens/game/game_screen.dart';
import '../../presentation/screens/result/result_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final auth = context.read<AuthBloc>().state;
      final isLoggedIn = auth is AuthAuthenticated;
      final isOnSplash = state.matchedLocation == '/splash';
      final isOnLogin = state.matchedLocation == '/login';

      if (isOnSplash) return null;
      if (!isLoggedIn && !isOnLogin) return '/login';
      if (isLoggedIn && isOnLogin) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/home', builder: (_, _) => const HomeScreen()),
      GoRoute(
        path: '/lobby/:category',
        builder: (_, s) => LobbyScreen(category: s.pathParameters['category']!),
      ),
      GoRoute(
        path: '/game/:gameId',
        builder: (_, s) => GameScreen(gameId: s.pathParameters['gameId']!),
      ),
      GoRoute(
        path: '/result/:gameId',
        builder: (_, s) => ResultScreen(gameId: s.pathParameters['gameId']!),
      ),
    ],
  );
}
