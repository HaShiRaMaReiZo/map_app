import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

// Events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String username;
  final String password;

  const LoginRequested({required this.username, required this.password});

  @override
  List<Object?> get props => [username, password];
}

class CheckLoginStatus extends AuthEvent {}

// States
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final User user;

  const AuthSuccess({required this.user});

  @override
  List<Object?> get props => [user];
}

class AuthFailure extends AuthState {
  final String message;

  const AuthFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService;
  final SharedPreferences _prefs;

  AuthBloc({required AuthService authService, required SharedPreferences prefs})
    : _authService = authService,
      _prefs = prefs,
      super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<CheckLoginStatus>(_onCheckLoginStatus);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final response = await _authService.login(event.username, event.password);

    response.when(
      success: (loginResponse) async {
        final user = User(
          username: event.username,
          password: event.password,
          token: loginResponse.token,
          isLoggedIn: true,
        );

        // Save login state
        await _prefs.setString('username', event.username);
        await _prefs.setString('token', loginResponse.token);
        await _prefs.setBool('isLoggedIn', true);

        emit(AuthSuccess(user: user));
      },
      failure: (message) {
        emit(AuthFailure(message: message));
      },
    );
  }

  Future<void> _onCheckLoginStatus(
    CheckLoginStatus event,
    Emitter<AuthState> emit,
  ) async {
    final isLoggedIn = _prefs.getBool('isLoggedIn') ?? false;
    final username = _prefs.getString('username') ?? '';
    final token = _prefs.getString('token') ?? '';

    if (isLoggedIn && username.isNotEmpty && token.isNotEmpty) {
      final user = User(
        username: username,
        password: '', // Don't store password
        token: token,
        isLoggedIn: true,
      );
      emit(AuthSuccess(user: user));
    } else {
      emit(AuthInitial());
    }
  }
}
