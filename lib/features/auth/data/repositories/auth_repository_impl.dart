import 'package:dio/dio.dart';
import 'package:laza_ecommerce_app/core/api/result.dart';
import 'package:laza_ecommerce_app/core/constants/app_strings.dart';
import 'package:laza_ecommerce_app/core/errors/failures.dart';
import 'package:laza_ecommerce_app/core/storage/cache_helper.dart';
import 'package:laza_ecommerce_app/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:laza_ecommerce_app/features/auth/data/models/auth_models.dart';
import 'package:laza_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  AuthRepositoryImpl(this.remote);

  @override
  Future<Result<AuthTokensModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final data = await remote.login(email: email, password: password);
      // save token and refreshToken to local storage
      AppSharedPreferences.setString(
        key: AppStrings.accessToken,
        value: data.accessToken,
      );
      AppSharedPreferences.setString(
        key: AppStrings.refreshToken,
        value: data.refreshToken,
      );
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      await remote.register(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> verifyEmail({
    required String email,
    required String otp,
  }) async {
    try {
      await remote.verifyEmail(email: email, otp: otp);
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    try {
      await remote.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      );
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> forgotPassword({required String email}) async {
    try {
      await remote.forgotPassword(email: email);
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await remote.logout();
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<MeModel>> me() async {
    try {
      final data = await remote.me();
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> resendOtp({required String email}) async {
    try {
      await remote.resendOtp(email: email);
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<void>> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    try {
      await remote.resetPassword(
        email: email,
        otp: otp,
        newPassword: newPassword,
      );
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  @override
  Future<Result<AuthTokensModel>> refreshToken({
    required String? refreshToken,
    bool useCookies = false,
  }) async {
    try {
      final data = await remote.refreshToken(
        refreshToken: refreshToken,
        useCookies: useCookies,
      );
      return Success(data);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }

  Failures _mapError(Object e) {
    if (e is DioException) {
      return ServerFailure.fromDioException(dioException: e);
    }
    return ServerFailure(errMessage: e.toString());
  }

  @override
  Future<Result<void>> validateOtp({
    required String email,
    required String otp,
  }) async {
    try {
      await remote.validateOtp(email: email, otp: otp);
      return const Success(null);
    } catch (e) {
      return FailureResult(_mapError(e));
    }
  }
}
