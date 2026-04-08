import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/discover/discover_screen.dart';
import '../../features/favorites/favorites_screen.dart';
import '../../features/location_detail/location_detail_screen.dart';
import '../../features/map/map_screen.dart';
import '../../features/news/news_detail_screen.dart';
import '../../features/news/news_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/search/search_screen.dart';
import '../../widgets/bottom_nav_shell.dart';
import '../constants/app_constants.dart';

// ── Route paths ─────────────────────────────────────────────────────────────
class AppRoutes {
  static const onboarding = '/onboarding';
  static const home = '/';
  static const discover = '/discover';
  static const map = '/map';
  static const news = '/news';
  static const favorites = '/favorites';
  static const profile = '/profile';
  static const search = '/search';
  static const locationDetail = '/location/:id';
}

// ── Router provider — plain Provider, no build_runner needed ────────────────
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    redirect: _redirect,
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.locationDetail,
        builder: (_, state) => LocationDetailScreen(
          locationId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.search,
        builder: (_, __) => const SearchScreen(),
      ),
      // Shell route — bottom navigation tabs
      ShellRoute(
        builder: (_, __, child) => BottomNavShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.discover,
            pageBuilder: (_, __) => _noTransition(const DiscoverScreen()),
          ),
          GoRoute(
            path: AppRoutes.map,
            pageBuilder: (_, __) => _noTransition(const MapScreen()),
          ),
          GoRoute(
            path: AppRoutes.news,
            pageBuilder: (_, __) => _noTransition(const NewsScreen()),
            routes: [
              GoRoute(
                path: ':id',
                builder: (_, state) => NewsDetailScreen(
                  newsId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.favorites,
            pageBuilder: (_, __) => _noTransition(const FavoritesScreen()),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (_, __) => _noTransition(const ProfileScreen()),
          ),
        ],
      ),
    ],
  );
});

// ── Helpers ──────────────────────────────────────────────────────────────────

Future<String?> _redirect(BuildContext context, GoRouterState state) async {
  final prefs = await SharedPreferences.getInstance();
  final onboardingDone = prefs.getBool(AppConstants.onboardingDoneKey) ?? false;

  final isOnboarding = state.matchedLocation == AppRoutes.onboarding;
  if (!onboardingDone && !isOnboarding) return AppRoutes.onboarding;

  if (state.matchedLocation == AppRoutes.home) return AppRoutes.discover;
  return null;
}

Page<void> _noTransition(Widget child) => CustomTransitionPage(
      child: child,
      transitionsBuilder: (_, __, ___, Widget page) => page,
    );
