import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/router/app_router.dart';
import '../core/theme/text_styles.dart';
import '../core/theme/tokens.dart';

/// Persistent bottom navigation shell used by GoRouter's ShellRoute.
class BottomNavShell extends StatelessWidget {
  const BottomNavShell({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: _PrimalBottomNav(),
    );
  }
}

class _PrimalBottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final currentIndex = _indexForLocation(location);

    return Container(
      decoration: BoxDecoration(
        color: PrimalColors.bgSurface,
        border: const Border(
          top: BorderSide(color: PrimalColors.border, width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.explore_outlined,
                activeIcon: Icons.explore,
                label: 'Entdecken',
                isActive: currentIndex == 0,
                onTap: () => context.go(AppRoutes.discover),
              ),
              _NavItem(
                icon: Icons.map_outlined,
                activeIcon: Icons.map,
                label: 'Karte',
                isActive: currentIndex == 1,
                onTap: () => context.go(AppRoutes.map),
              ),
              _NavItem(
                icon: Icons.newspaper_outlined,
                activeIcon: Icons.newspaper,
                label: 'News',
                isActive: currentIndex == 2,
                onTap: () => context.go(AppRoutes.news),
              ),
              _NavItem(
                icon: Icons.bookmark_border,
                activeIcon: Icons.bookmark,
                label: 'Favoriten',
                isActive: currentIndex == 3,
                onTap: () => context.go(AppRoutes.favorites),
              ),
              _NavItem(
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                label: 'Profil',
                isActive: currentIndex == 4,
                onTap: () => context.go(AppRoutes.profile),
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _indexForLocation(String location) {
    if (location.startsWith(AppRoutes.map)) return 1;
    if (location.startsWith(AppRoutes.news)) return 2;
    if (location.startsWith(AppRoutes.favorites)) return 3;
    if (location.startsWith(AppRoutes.profile)) return 4;
    return 0; // discover default
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: PrimalDuration.fast,
              child: Icon(
                isActive ? activeIcon : icon,
                key: ValueKey(isActive),
                color: isActive
                    ? PrimalColors.primary
                    : PrimalColors.textTertiary,
                size: 24,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: PrimalTextStyles.labelSm.copyWith(
                color: isActive
                    ? PrimalColors.primary
                    : PrimalColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
