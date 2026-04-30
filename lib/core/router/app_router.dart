import 'package:go_router/go_router.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/lobby/lobby_screen.dart';
import '../../presentation/screens/game/game_screen.dart';
import '../../presentation/screens/result/result_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/leaderboard/leaderboard_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        builder: (_, _a) => const HomeScreen(),
      ),
      GoRoute(
        path: '/lobby/:category',
        builder: (_, s) => LobbyScreen(
          category: s.pathParameters['category']!,
        ),
      ),
      GoRoute(
        path: '/game/:gameId',
        builder: (_, s) => GameScreen(
          gameId: s.pathParameters['gameId']!,
        ),
      ),
      GoRoute(
        path: '/result/:gameId',
        builder: (_, s) => ResultScreen(
          gameId: s.pathParameters['gameId']!,
        ),
      ),
      GoRoute(
        path: '/profile',
        builder: (_, _a) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/leaderboard',
        builder: (_, _a) => const LeaderboardScreen(),
      ),
    ],
  );
}
