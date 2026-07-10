import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_practice/core/error/failures.dart';
import 'package:flutter_practice/core/usecases/usecase.dart';
import 'package:flutter_practice/features/auth/domain/usecases/check_auth_usecase.dart';
import 'package:flutter_practice/features/auth/domain/usecases/get_currentuser_usecase.dart';
import 'package:flutter_practice/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_practice/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutter_practice/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_practice/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;
  final LogoutUsecase logoutUsecase;
  final GetCurrentuserUsecase getCurrentuserUsecase;
  final CheckAuthUsecase checkAuthUsecase;

  AuthBloc({
    required this.loginUsecase,
    required this.logoutUsecase,
    required this.getCurrentuserUsecase,
    required this.checkAuthUsecase,
  }) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await checkAuthUsecase(NoParams());

    await result.fold(
      (left) {
        emit(AuthUnaunthenticated());
      },
      (right) async {
        if (right) {
          final userResult = await getCurrentuserUsecase(NoParams());

          userResult.fold(
            (left) {
              emit(AuthUnaunthenticated());
            },
            (right) {
              emit(AuthAuthenticated(userEntity: right));
            },
          );
        } else {
          emit(AuthUnaunthenticated());
        }
      },
    );
  }

  Future _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await loginUsecase(
      LoginParams(email: event.email, password: event.password),
    );

    result.fold(
      (left) {
        String message = 'AUTH ERROR';
        if (left is InvalidCredentialsFailure) {
          message = 'Wrong Email or Password';
        } else if (left is ServerFailure) {
          message = 'Server Failure';
        }
        emit(AuthError(message: message));
      },
      (right) {
        emit(AuthAuthenticated(userEntity: right));
      },
    );
  }

  Future _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await logoutUsecase(NoParams());

    result.fold(
      (left) {
        emit(AuthError(message: 'Logout Error'));
      },
      (right) {
        emit(AuthUnaunthenticated());
      },
    );
  }
}
