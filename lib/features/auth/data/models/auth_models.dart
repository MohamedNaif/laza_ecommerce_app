class AuthTokensModel {
  final String accessToken;
  final String refreshToken;
  final DateTime? expiresAtUtc;

  AuthTokensModel({
    required this.accessToken,
    required this.refreshToken,
    this.expiresAtUtc,
  });

  factory AuthTokensModel.fromJson(Map<String, dynamic> json) {
    return AuthTokensModel(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      expiresAtUtc: json['expiresAtUtc'] != null
          ? DateTime.tryParse(json['expiresAtUtc'])
          : null,
    );
  }
}

class MeModel {
  final String userId;
  final String email;
  final String fullName;
  final String? profilePicture;

  MeModel({
    required this.userId,
    required this.email,
    required this.fullName,
    this.profilePicture,
  });

  factory MeModel.fromJson(Map<String, dynamic> json) {
    return MeModel(
      userId: json['userId'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      profilePicture: json['profilePicture'] as String?,
    );
  }
}
