import 'package:flutter/foundation.dart';

/// 注册请求模型类
///
/// 用于表示用户注册请求的数据模型
@immutable
class RegisterRequestModel {
  /// 构造函数
  const RegisterRequestModel({
    required this.username,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.agreeToTerms,
  });

  /// 从Map创建实例
  factory RegisterRequestModel.fromMap(Map<String, dynamic> map) =>
      RegisterRequestModel(
        username: map['username'] ?? '',
        email: map['email'] ?? '',
        password: map['password'] ?? '',
        confirmPassword: map['confirmPassword'] ?? '',
        agreeToTerms: map['agreeToTerms'] ?? false,
      );

  /// 用户名
  final String username;

  /// 邮箱地址
  final String email;

  /// 密码
  final String password;

  /// 确认密码
  final String confirmPassword;

  /// 是否同意条款
  final bool agreeToTerms;

  /// 转换为Map
  Map<String, dynamic> toMap() => {
        'username': username,
        'email': email,
        'password': password,
        'confirmPassword': confirmPassword,
        'agreeToTerms': agreeToTerms,
      };

  /// 转换为API请求格式（不包含确认密码和条款同意）
  Map<String, dynamic> toApiMap() => {
        'username': username,
        'email': email,
        'password': password,
      };

  /// 验证数据有效性
  bool get isValid =>
      username.isNotEmpty &&
      email.isNotEmpty &&
      password.isNotEmpty &&
      confirmPassword.isNotEmpty &&
      password == confirmPassword &&
      agreeToTerms;

  /// 获取验证错误信息
  String? get validationError {
    if (username.isEmpty) {
      return 'username_required';
    }
    if (email.isEmpty) {
      return 'email_required';
    }
    if (password.isEmpty) {
      return 'password_required';
    }
    if (confirmPassword.isEmpty) {
      return 'confirm_password_required';
    }
    if (password != confirmPassword) {
      return 'passwords_not_match';
    }
    if (!agreeToTerms) {
      return 'terms_not_agreed';
    }
    return null;
  }

  @override
  String toString() =>
      'RegisterRequestModel(username: $username, email: $email, '
      'agreeToTerms: $agreeToTerms)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is RegisterRequestModel &&
        other.username == username &&
        other.email == email &&
        other.password == password &&
        other.confirmPassword == confirmPassword &&
        other.agreeToTerms == agreeToTerms;
  }

  @override
  int get hashCode =>
      username.hashCode ^
      email.hashCode ^
      password.hashCode ^
      confirmPassword.hashCode ^
      agreeToTerms.hashCode;
}
