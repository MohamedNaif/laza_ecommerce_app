import 'package:laza_ecommerce_app/core/api/api_consumer.dart';
import 'package:laza_ecommerce_app/core/api/end_points.dart';
import 'package:laza_ecommerce_app/features/auth/data/models/auth_models.dart';

abstract class AuthRemoteDataSource {
  Future<AuthTokensModel> login({
    required String email,
    required String password,
  });
  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  });
  Future<void> verifyEmail({required String email, required String otp});
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmNewPassword,
  });
  Future<void> forgotPassword({required String email});
  Future<void> logout();
  Future<MeModel> me();
  Future<void> resendOtp({required String email});
  Future<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  });
  Future<void> validateOtp({required String email, required String otp});
  Future<AuthTokensModel> refreshToken({
    required String? refreshToken,
    bool useCookies = false,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiConsumer api;
  AuthRemoteDataSourceImpl(this.api);

  @override
  Future<AuthTokensModel> login({
    required String email,
    required String password,
  }) async {
    final res = await api.post(
      path: EndPoints.login,
      body: {'email': email, 'password': password},
    );
    return AuthTokensModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    await api.post(
      path: EndPoints.register,
      body: {
        'email': email,
        'password': password,
        'firstName': firstName,
        'lastName': lastName,
      },
    );
  }

  @override
  Future<void> verifyEmail({required String email, required String otp}) async {
    await api.post(
      path: EndPoints.verifyEmail,
      body: {'email': email, 'otp': otp},
    );
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    await api.post(
      path: EndPoints.changePassword,
      body: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
        'confirmNewPassword': confirmNewPassword,
      },
    );
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await api.post(path: EndPoints.forgotPassword, body: {'email': email});
  }

  @override
  Future<void> logout() async {
    await api.post(path: EndPoints.logout);
  }

  @override
  Future<MeModel> me() async {
    final res = await api.get(path: EndPoints.me);
    return MeModel.fromJson(res as Map<String, dynamic>);
  }

  @override
  Future<void> resendOtp({required String email}) async {
    await api.post(path: EndPoints.resendOtp, body: {'email': email});
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    await api.post(
      path: EndPoints.resetPassword,
      body: {'email': email, 'otp': otp, 'newPassword': newPassword},
    );
  }

  @override
  Future<void> validateOtp({required String email, required String otp}) async {
    await api.post(
      path: EndPoints.validateOtp,
      body: {'email': email, 'otp': otp},
    );
  }

  @override
  Future<AuthTokensModel> refreshToken({
    required String? refreshToken,
    bool useCookies = false,
  }) async {
    final res = await api.post(
      path: EndPoints.refreshToken,
      body: {'refreshToken': refreshToken, 'useCookies': useCookies},
    );
    return AuthTokensModel.fromJson(res as Map<String, dynamic>);
  }
}
