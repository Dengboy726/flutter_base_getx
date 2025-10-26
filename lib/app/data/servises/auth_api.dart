import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../core/network/api_service.dart';
import '../../core/storage/storage_manager.dart';

/// 认证相关 API 服务
class AuthApiService {
  /// API 服务实例
  final apiService = Get.find<ApiService>();

  /// 存储管理器实例
  final storageManager = Get.find<StorageManager>();

  /// 账号登录
  Future accountLogin(Map<String, dynamic> data) =>
      apiService.post('/sys/auth/login', data: data);

  /// 手机号登录
  Future mobileLogin(Map<String, dynamic> data) =>
      apiService.post('/auth/mobile-login', data: data);

  /// 第三方登录
  Future thirdLogin(Map<String, dynamic> data) =>
      apiService.post('/auth/third-login', data: data);

  /// 刷新 token
  Future refreshToken(String refreshToken) =>
      apiService.post('/auth/refresh', data: {'refresh_token': refreshToken});

  /// 注册
  Future register(Map<String, dynamic> data) =>
      apiService.post('/auth/register', data: data);

  /// 忘记密码
  Future forgotPassword(Map<String, dynamic> data) =>
      apiService.post('/auth/forgot-password', data: data);


  /// 上传头像
  Future uploadAvatar(String filePath) =>
      apiService.uploadFile('/user/avatar', filePath);

  /// 下载用户头像
  Future<void> downloadAvatar(String savePath) =>
      apiService.downloadFile('/user/avatar', savePath);

  /// 退出登录
  Future<void> logout() async {
    await apiService.post('/auth/logout');
    StorageManager().clearUserData();
  }
}
