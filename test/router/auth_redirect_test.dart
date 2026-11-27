import 'package:flutter_test/flutter_test.dart';
import 'package:quest_board/auth/bloc/auth_bloc.dart';
import 'package:quest_board/auth/data/model/app_user.dart';
import 'package:quest_board/router.dart';

void main() {
  final testUser = AppUser(
    id: 'user_1',
    email: 'hero@example.com',
    nickname: 'Hero',
    myCampaignIds: [],
    joinedCampaignIds: [],
  );

  group('resolveAuthRedirect', () {
    test('stays on /splash while AuthBlocInitial', () {
      expect(
        resolveAuthRedirect(
          authState: AuthBlocInitial(),
          currentPath: '/splash',
        ),
        isNull,
      );
      expect(
        resolveAuthRedirect(authState: AuthBlocInitial(), currentPath: '/'),
        equals('/splash'),
      );
    });

    test('redirects from /splash to /login when unauthenticated', () {
      expect(
        resolveAuthRedirect(
          authState: AuthUnauthenticated(),
          currentPath: '/splash',
        ),
        equals('/login'),
      );
    });

    test('redirects from /splash to / when authenticated', () {
      expect(
        resolveAuthRedirect(
          authState: AuthAuthenticated(testUser),
          currentPath: '/splash',
        ),
        equals('/'),
      );
    });

    test('keeps unauthenticated user on /login and /registration', () {
      expect(
        resolveAuthRedirect(
          authState: AuthUnauthenticated(),
          currentPath: '/login',
        ),
        isNull,
      );
      expect(
        resolveAuthRedirect(
          authState: AuthUnauthenticated(),
          currentPath: '/registration',
        ),
        isNull,
      );
    });

    test('redirects unauthenticated user from protected routes to /login', () {
      expect(
        resolveAuthRedirect(authState: AuthUnauthenticated(), currentPath: '/'),
        equals('/login'),
      );
      expect(
        resolveAuthRedirect(
          authState: AuthUnauthenticated(),
          currentPath: '/settings',
        ),
        equals('/login'),
      );
    });

    test('redirects authenticated user away from /login and /registration', () {
      expect(
        resolveAuthRedirect(
          authState: AuthAuthenticated(testUser),
          currentPath: '/login',
        ),
        equals('/'),
      );
      expect(
        resolveAuthRedirect(
          authState: AuthAuthenticated(testUser),
          currentPath: '/registration',
        ),
        equals('/'),
      );
    });

    test('keeps authenticated user on /settings on AuthActionFailure', () {
      expect(
        resolveAuthRedirect(
          authState: AuthActionFailure(testUser, 'Invalid password'),
          currentPath: '/settings',
        ),
        isNull,
      );
    });

    test('does not redirect during AuthLoading', () {
      expect(
        resolveAuthRedirect(authState: AuthLoading(), currentPath: '/login'),
        isNull,
      );
      expect(
        resolveAuthRedirect(authState: AuthLoading(), currentPath: '/settings'),
        isNull,
      );
    });
  });
}
