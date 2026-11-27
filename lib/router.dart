import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quest_board/auth/bloc/auth_bloc.dart';
import 'package:quest_board/auth/view/login_page.dart';
import 'package:quest_board/auth/view/registration_page.dart';
import 'package:quest_board/campaign_detail/view/campaign_calendar_page.dart';
import 'package:quest_board/campaign_detail/view/campaign_heroes_page.dart';
import 'package:quest_board/campaign_list/view/campaign_list_page.dart';
import 'package:quest_board/settings/view/settings_page.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<AuthBlocState> stream) {
    _subscription = stream.listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription<AuthBlocState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

GoRouter? _router;

String? resolveAuthRedirect({
  required AuthBlocState authState,
  required String currentPath,
}) {
  final isSplash = currentPath == '/splash';
  final isAuthRoute = currentPath == '/login' || currentPath == '/registration';

  if (authState is AuthBlocInitial) {
    return isSplash ? null : '/splash';
  }

  if (authState is AuthLoading) {
    return null;
  }

  final isLoggedIn = authState is AuthAuthenticated;

  if (!isLoggedIn) {
    return isAuthRoute ? null : '/login';
  }

  if (isSplash || isAuthRoute) {
    return '/';
  }

  return null;
}

class _SplashPage extends StatelessWidget {
  const _SplashPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}

GoRouter getRouter({required AuthBloc authBloc}) {
  _router ??= GoRouter(
    initialLocation: '/splash',
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (context, state) => resolveAuthRedirect(
      authState: authBloc.state,
      currentPath: state.uri.path,
    ),
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const _SplashPage(),
      ),
      GoRoute(
        path: '/',
        name: 'campaign_list',
        builder: (context, state) => const CampaignListPage(),
      ),
      GoRoute(
        path: '/registration',
        name: 'registration',
        builder: (context, state) => const RegistrationPage(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: '/campaign/:id',
        name: 'campaign_detail',
        redirect: (context, state) {
          final id = state.pathParameters['id']!;
          return '/campaign/$id/calendar';
        },
      ),
      GoRoute(
        path: '/campaign/:id/calendar',
        name: 'campaign_calendar',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          final currentUserId = authBloc.state is AuthAuthenticated
              ? (authBloc.state as AuthAuthenticated).user.id
              : '';
          return CampaignCalendarPage(
            campaignId: id,
            currentUserId: currentUserId,
          );
        },
      ),
      GoRoute(
        path: '/campaign/:id/heroes',
        name: 'campaign_heroes',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          final currentUserId = authBloc.state is AuthAuthenticated
              ? (authBloc.state as AuthAuthenticated).user.id
              : '';
          return CampaignHeroesPage(
            campaignId: id,
            currentUserId: currentUserId,
          );
        },
      ),
    ],
  );
  return _router!;
}
