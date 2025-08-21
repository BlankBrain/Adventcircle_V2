import '../base/base_model.dart';
import 'user_model.dart';

class AuthResponse extends BaseResponse {
  final String? accessToken;
  final String? refreshToken;
  final UserModel? user;
  final int? expiresIn;
  final String? tokenType;
  
  AuthResponse({
    required super.success,
    super.message,
    this.accessToken,
    this.refreshToken,
    this.user,
    this.expiresIn,
    this.tokenType = 'Bearer',
  }) : super(data: user);
  
  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      success: BaseModel.parseBool(json['success'], defaultValue: true),
      message: BaseModel.parseString(json['message']),
      accessToken: BaseModel.parseString(json['accessToken'] ?? json['access_token'] ?? json['token']),
      refreshToken: BaseModel.parseString(json['refreshToken'] ?? json['refresh_token']),
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      expiresIn: BaseModel.parseInt(json['expiresIn'] ?? json['expires_in']),
      tokenType: BaseModel.parseString(json['tokenType'] ?? json['token_type']) ?? 'Bearer',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'user': user?.toJson(),
      'expiresIn': expiresIn,
      'tokenType': tokenType,
    };
  }
}

class LoginRequest {
  final String email;
  final String password;
  final bool rememberMe;
  
  LoginRequest({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'rememberMe': rememberMe,
    };
  }
}

class RegisterRequest {
  final String email;
  final String password;
  final String? firstName;
  final String? lastName;
  final String? username;
  final String? phoneNumber;
  final String? churchId;
  
  RegisterRequest({
    required this.email,
    required this.password,
    this.firstName,
    this.lastName,
    this.username,
    this.phoneNumber,
    this.churchId,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'username': username,
      'phoneNumber': phoneNumber,
      'churchId': churchId,
    };
  }
}

class ForgotPasswordRequest {
  final String email;
  
  ForgotPasswordRequest({required this.email});
  
  Map<String, dynamic> toJson() {
    return {
      'email': email,
    };
  }
}

class ResetPasswordRequest {
  final String token;
  final String newPassword;
  
  ResetPasswordRequest({
    required this.token,
    required this.newPassword,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'newPassword': newPassword,
    };
  }
}

class ChangePasswordRequest {
  final String currentPassword;
  final String newPassword;
  
  ChangePasswordRequest({
    required this.currentPassword,
    required this.newPassword,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'currentPassword': currentPassword,
      'newPassword': newPassword,
    };
  }
}

class RefreshTokenRequest {
  final String refreshToken;
  
  RefreshTokenRequest({required this.refreshToken});
  
  Map<String, dynamic> toJson() {
    return {
      'refreshToken': refreshToken,
    };
  }
}

class VerifyEmailRequest {
  final String token;
  
  VerifyEmailRequest({required this.token});
  
  Map<String, dynamic> toJson() {
    return {
      'token': token,
    };
  }
}

class ResendVerificationRequest {
  final String email;
  
  ResendVerificationRequest({required this.email});
  
  Map<String, dynamic> toJson() {
    return {
      'email': email,
    };
  }
}