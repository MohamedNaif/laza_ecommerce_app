import 'package:laza_ecommerce_app/core/api/result.dart';
import 'package:laza_ecommerce_app/features/auth/data/models/auth_models.dart';

abstract class AuthRepository {
  Future<Result<AuthTokensModel>> login({
    required String email,
    required String password,
  });
  Future<Result<void>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  });
  Future<Result<void>> verifyEmail({
    required String email,
    required String otp,
  });
  Future<Result<void>> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmNewPassword,
  });
  Future<Result<void>> forgotPassword({required String email});
  Future<Result<void>> logout();
  Future<Result<MeModel>> me();
  Future<Result<void>> resendOtp({required String email});
  Future<Result<void>> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  });
  Future<Result<AuthTokensModel>> refreshToken({
    required String? refreshToken,
    bool useCookies = false,
  });
  Future<Result<void>> validateOtp({
    required String email,
    required String otp,
  });
}
