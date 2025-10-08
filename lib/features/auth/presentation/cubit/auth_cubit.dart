import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce_app/features/auth/data/models/auth_models.dart';
import 'package:laza_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repo;
  AuthCubit(this.repo) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    final res = await repo.login(email: email, password: password);
    res.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (tokens) => emit(AuthAuthenticated(tokens)),
    );
  }

  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    emit(AuthLoading());
    final res = await repo.register(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
    );
    res.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(AuthRegistered()),
    );
  }

  Future<void> verifyEmail({required String email, required String otp}) async {
    emit(AuthLoading());
    final res = await repo.verifyEmail(email: email, otp: otp);
    res.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(AuthEmailVerified()),
    );
  }

  Future<void> me() async {
    emit(AuthLoading());
    final res = await repo.me();
    res.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (me) => emit(AuthMeLoaded(me)),
    );
  }

  Future<void> resendOtp({required String email}) async {
    emit(AuthLoading());
    final res = await repo.resendOtp(email: email);
    res.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(AuthOtpResent()),
    );
  }

  Future<void> forgotPassword({required String email}) async {
    emit(AuthLoading());
    final res = await repo.forgotPassword(email: email);
    res.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(AuthForgotSent()),
    );
  }

  Future<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    emit(AuthLoading());
    final res = await repo.resetPassword(
      email: email,
      otp: otp,
      newPassword: newPassword,
    );
    res.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(AuthPasswordReset()),
    );
  }

  Future<void> validateOtp({required String email, required String otp}) async {
    emit(AuthLoading());
    final res = await repo.validateOtp(email: email, otp: otp);
    res.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (_) => emit(AuthOtpValidated()),
    );
  }
}
