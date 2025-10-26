/// 认证数据模型
///
/// 包含访问令牌和刷新令牌信息
class AuthResponse {
  /// 构造函数
  const AuthResponse({
    required this.accessTokenExpire,
    required this.refreshTokenExpire,
    required this.accessToken,
    required this.refreshToken,
  });

  /// 从JSON创建实例
  factory AuthResponse.fromJson(Map<String, dynamic> json) => AuthResponse(
        accessToken: json['access_token'] ?? '',
        refreshToken: json['refresh_token'] ?? '',
        accessTokenExpire: json['accessTokenExpire']?.toString() ?? '',
        refreshTokenExpire: json['refreshTokenExpire']?.toString() ?? '',
      );

  /// 访问令牌过期时间
  final String accessTokenExpire;

  /// 刷新令牌过期时间
  final String refreshTokenExpire;

  /// 访问令牌
  final String accessToken;

  /// 刷新令牌
  final String refreshToken;
}
