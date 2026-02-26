import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../views/dashboard_screen.dart';
import '../../views/strategic_screen.dart';
import '../../views/daftar_selengkapnya_screen.dart';
import '../../views/profile_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// Halaman tanpa animasi perpindahan.
Page<void> _noTransitionPage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
    transitionsBuilder: (context, animation, secondaryAnimation, child) => child,
  );
}

GoRouter createAppRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (context, state) => _noTransitionPage(
          state,
          const DashboardScreen(),
        ),
      ),
      GoRoute(
        path: '/daftar-selengkapnya',
        pageBuilder: (context, state) => _noTransitionPage(
          state,
          const DaftarSelengkapnyaScreen(),
        ),
      ),
      GoRoute(
        path: '/profile',
        pageBuilder: (context, state) => _noTransitionPage(
          state,
          const ProfileScreen(),
        ),
      ),
      GoRoute(
        path: '/strategic',
        pageBuilder: (context, state) => _noTransitionPage(
          state,
          const StrategicScreen(),
        ),
        routes: [
          GoRoute(
            path: 'table',
            pageBuilder: (context, state) {
              final config = state.extra as StrategicTableConfig?;
              if (config == null) {
                return _noTransitionPage(state, const StrategicScreen());
              }
              return _noTransitionPage(
                state,
                StrategicTableFullScreenScreen(config: config),
              );
            },
          ),
        ],
      ),
    ],
  );
}
