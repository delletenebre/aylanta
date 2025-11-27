import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../pages/error_page.dart';
import '../pages/home_layout.dart';
import '../pages/selections_page.dart';
import '../pages/movies_page.dart';

import 'auth_provider.dart';

export 'locale_provider.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final mainNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'main');

/// провайдер хранилища
final routerProvider = Provider<GoRouter>(
  (ref) => GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    refreshListenable: RouteRefreshListenable(ref),
    redirect: (context, state) {
      final location = state.uri.path.toString();

      /// контроллер авторизации
      final account = ref.read(authProvider.notifier);
      // if (account.isAuthenticated) {
      //   /// ^ если пользователь авторизован
      //   // if (location.startsWith('/signin') || location.startsWith('/loading')) {
      //   //   return '/';
      //   // }
      // } else {
      //   /// ^ если пользователь НЕ авторизован
      //   // if (!location.startsWith('/signin')) {
      //   //   // if (ref.read(authProvider).isLoading) {
      //   //   //   return '/loading';
      //   //   // } else {
      //   //   return '/signin';
      //   //   // }
      //   // }
      // }

      return null;
    },
    errorBuilder: (context, state) => const ErrorPage(),
    routes: [
      /// страница авторизации
      // GoRoute(
      //   path: '/signin',
      //   builder: (context, state) {
      //     return const SigninPage();
      //   },
      // ),
      GoRoute(
        path: '/',
        builder: (context, state) {
          return const HomeLayout();
        },
      ),

      // ShellRoute(
      //   navigatorKey: mainNavigatorKey,
      //   builder: (context, state, child) {
      //     return HomeLayout();
      //   },
      //   routes: [
      //     /// стартовая страница
      //     GoRoute(
      //       path: '/',
      //       builder: (context, state) {
      //         return const MoviesPage();
      //       },
      //     ),
      //   ],
      // ),
    ],
  ),
);

class RouteRefreshListenable extends Listenable {
  VoidCallback? _listener;

  RouteRefreshListenable(Ref ref) {
    ref.listen(authProvider, (previous, next) {
      _listener?.call();
    });
  }

  @override
  void addListener(VoidCallback listener) {
    _listener = listener;
  }

  @override
  void removeListener(VoidCallback listener) {
    _listener = null;
  }
}
