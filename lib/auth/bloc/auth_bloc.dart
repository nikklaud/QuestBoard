import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:quest_board/auth/data/model/app_user.dart';
import 'package:quest_board/auth/data/repo/abstract_auth_repo.dart';
import 'package:talker_flutter/talker_flutter.dart';

part 'auth_bloc_event.dart';
part 'auth_bloc_state.dart';

class AuthBloc extends Bloc<AuthBlocEvent, AuthBlocState> {
  AuthBloc() : super(AuthBlocInitial()) {
    // Reactive auth state listener
    FirebaseAuth.instance.authStateChanges().listen((_) {
      add(CheckAuthStatusRequest());
    });

    //login
    on<LoginRequest>((event, emit) async {
      emit(AuthLoading());
      try {
        GetIt.I<Talker>().debug('Login request block event');
        final user = await GetIt.I<AbstractAuthRepo>().login(
          email: event.email,
          password: event.password,
        );
        emit(AuthAuthenticated(user));
      } catch (e) {
        GetIt.I<Talker>().error(e.toString());
        emit(AuthFailure(_mapAuthError(e)));
      }
    });
    //  register
    on<RegisterRequest>((event, emit) async {
      emit(AuthLoading());
      try {
        GetIt.I<Talker>().debug('Register request block event');
        final user = await GetIt.I<AbstractAuthRepo>().register(
          email: event.email,
          password: event.password,
          nickname: event.nickname,
        );
        emit(AuthAuthenticated(user));
        GetIt.I<Talker>().debug('User: ${user.nickname} succesfull registered');
      } catch (e) {
        emit(AuthFailure(_mapAuthError(e)));
        GetIt.I<Talker>().error(e.toString());
      }
    });

    //Check auth status
    on<CheckAuthStatusRequest>((event, emit) async {
      try {
        final user = await GetIt.I<AbstractAuthRepo>().getCurrentUser();

        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(AuthUnauthenticated());
        }
      } catch (e) {
        GetIt.I<Talker>().error('CheckAuthStatusRequest failed: $e');
        emit(AuthFailure(_mapAuthError(e)));
      }
    });

    //Logout
    on<LogoutRequest>((event, emit) async {
      final previousUser = state is AuthAuthenticated
          ? (state as AuthAuthenticated).user
          : null;
      try {
        await GetIt.I<AbstractAuthRepo>().logout();
        emit(AuthUnauthenticated());
      } catch (e) {
        GetIt.I<Talker>().error(e.toString());
        if (previousUser != null) {
          emit(AuthActionFailure(previousUser, _mapAuthError(e)));
        } else {
          emit(AuthFailure(_mapAuthError(e)));
        }
      }
    });

    on<DeleteAccountRequest>((event, emit) async {
      final previousUser = state is AuthAuthenticated
          ? (state as AuthAuthenticated).user
          : null;
      emit(AuthLoading());
      try {
        await GetIt.I<AbstractAuthRepo>().deleteAccount(
          nickname: event.nickname,
          password: event.password,
        );
        emit(AuthUnauthenticated());
      } catch (e) {
        GetIt.I<Talker>().error('Account deletion failed: $e');
        final message = _mapAuthError(e);
        if (previousUser != null) {
          emit(AuthActionFailure(previousUser, message));
        } else {
          emit(AuthFailure(message));
        }
      }
    });

    // Initial auth check
    Future.microtask(() => add(CheckAuthStatusRequest()));
  }

  String _mapAuthError(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'invalid-email':
          return 'Please enter a valid email address.';
        case 'user-disabled':
          return 'This account has been disabled.';
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          return 'Invalid email or password.';
        case 'email-already-in-use':
          return 'An account with this email already exists.';
        case 'weak-password':
          return 'Password is too weak. Please choose a stronger password.';
        case 'too-many-requests':
          return 'Too many attempts. Please try again later.';
        case 'network-request-failed':
          return 'Network error. Please check your internet connection.';
        case 'requires-recent-login':
          return 'Please re-enter your password to confirm this action.';
        default:
          return error.message ?? 'Authentication error. Please try again.';
      }
    }
    if (error is ArgumentError && error.message != null) {
      return error.message.toString();
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Something went wrong. Please try again.';
  }
}
