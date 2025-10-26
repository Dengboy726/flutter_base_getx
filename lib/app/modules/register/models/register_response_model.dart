import 'package:flutter/foundation.dart';

/// 注册响应模型类
///
/// 用于表示用户注册响应的数据模型
@immutable
class RegisterResponseModel {
  /// 构造函数
  const RegisterResponseModel({
    required this.success,
    required this.message,
    this.userId,
    this.username,
    this.email,
    this.accessToken,
    this.refreshToken,
    this.tokenExpiresAt,
    this.errorCode,
  });

  /// 从Map创建实例
  factory RegisterResponseModel.fromMap(Map<String, dynamic> map) =>
      RegisterResponseModel(
        success: map['success'] ?? false,
        message: map['message'] ?? '',
        userId: map['userId'],
        username: map['username'],
        email: map['email'],
        accessToken: map['accessToken'],
        refreshToken: map['refreshToken'],
        tokenExpiresAt: map['tokenExpiresAt'],
        errorCode: map['errorCode'],
      );

  /// 错误响应构造函数
  factory RegisterResponseModel.error({
    required String message,
    String? errorCode,
  }) =>
      RegisterResponseModel(
        success: false,
        message: message,
        errorCode: errorCode,
      );

  /// 成功响应构造函数
  factory RegisterResponseModel.success({
    required String message,
    int? userId,
    String? username,
    String? email,
    String? accessToken,
    String? refreshToken,
    String? tokenExpiresAt,
  }) =>
      RegisterResponseModel(
        success: true,
        message: message,
        userId: userId,
        username: username,
        email: email,
        accessToken: accessToken,
        refreshToken: refreshToken,
        tokenExpiresAt: tokenExpiresAt,
      );

  /// 是否成功
  final bool success;

  /// 响应消息
  final String message;

  /// 用户ID（如果注册成功）
  final int? userId;

  /// 用户名
  final String? username;

  /// 邮箱地址
  final String? email;

  /// 访问令牌
  final String? accessToken;

  /// 刷新令牌
  final String? refreshToken;

  /// 令牌过期时间
  final String? tokenExpiresAt;

  /// 错误代码
  final String? errorCode;

  /// 转换为Map
  Map<String, dynamic> toMap() => {
        'success': success,
        'message': message,
        'userId': userId,
        'username': username,
        'email': email,
        'accessToken': accessToken,
        'refreshToken': refreshToken,
        'tokenExpiresAt': tokenExpiresAt,
        'errorCode': errorCode,
      };

  /// 是否有令牌
  bool get hasToken => accessToken != null && accessToken!.isNotEmpty;

  /// 是否注册成功
  bool get isRegistrationSuccessful => success && userId != null;

  @override
  String toString() =>
      'RegisterResponseModel(success: $success, message: $message, '
      'userId: $userId)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is RegisterResponseModel &&
        other.success == success &&
        other.message == message &&
        other.userId == userId &&
        other.username == username &&
        other.email == email &&
        other.accessToken == accessToken &&
        other.refreshToken == refreshToken &&
        other.tokenExpiresAt == tokenExpiresAt &&
        other.errorCode == errorCode;
  }

  @override
  int get hashCode =>
      success.hashCode ^
      message.hashCode ^
      userId.hashCode ^
      username.hashCode ^
      email.hashCode ^
      accessToken.hashCode ^
      refreshToken.hashCode ^
      tokenExpiresAt.hashCode ^
      errorCode.hashCode;
}
