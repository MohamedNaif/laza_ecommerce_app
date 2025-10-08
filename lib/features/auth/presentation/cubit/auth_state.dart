part of 'auth_cubit.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
}

class AuthAuthenticated extends AuthState {
  final AuthTokensModel tokens;
  AuthAuthenticated(this.tokens);
}

class AuthRegistered extends AuthState {}

class AuthEmailVerified extends AuthState {}

class AuthMeLoaded extends AuthState {
  final MeModel me;
  AuthMeLoaded(this.me);
}

class AuthOtpResent extends AuthState {}

class AuthForgotSent extends AuthState {}

class AuthPasswordReset extends AuthState {}

class AuthOtpValidated extends AuthState {}
