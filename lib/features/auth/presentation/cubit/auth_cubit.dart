import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
  }) : super(const AuthInitial());

  Future<void> login(String email, String password) async {
    emit(const AuthLoading());

    final result = await loginUseCase(
      LoginParams(email: email, password: password),
    );

    result.fold(
      (failure) => emit(AuthError(failure.message ?? 'Login failed')),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> register(String email, String password) async {
    emit(const AuthLoading());

    final result = await registerUseCase(
      RegisterParams(email: email, password: password),
    );

    result.fold(
      (failure) => emit(AuthError(failure.message ?? 'Registration failed')),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> logout() async {
    emit(const AuthLoading());

    final result = await logoutUseCase(NoParams());

    result.fold(
      (failure) => emit(AuthError(failure.message ?? 'Logout failed')),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  void checkAuthStatus() {
    // This will be called on app start to check if user is logged in
    // For now, emit unauthenticated
    emit(const AuthUnauthenticated());
  }
}
