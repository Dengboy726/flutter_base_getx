import 'package:get/get.dart';

import '../../core/network/api_service.dart';

/// 用户相关 API 服务
class UserApiService extends ApiService {
  /// API 服务实例
  final apiService = Get.find<ApiService>();

  /// 获取用户信息
  Future getUserInfo() => apiService.get('/user/info');
}
