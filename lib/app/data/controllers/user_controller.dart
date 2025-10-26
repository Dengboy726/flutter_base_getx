import 'package:get/get.dart';
import '../../core/storage/storage_manager.dart';
import '../../core/utils/logger.dart';
import '../../core/network/api_service.dart';
import '../models/auth_response.dart';
import '../models/user_info_model.dart';
import '../servises/auth_api.dart';
import '../servises/user_api.dart';

/// 用户状态管理控制器
///
/// 负责管理用户信息、权限、认证状态等
/// 使用GetX进行状态管理，支持响应式更新
class UserController extends GetxController {
  /// 存储管理器实例
  final StorageManager _storage = StorageManager();

  // ==================== 状态变量 ====================

  /// 用户信息
  final Rx<UserInfo?> user = Rx<UserInfo?>(null);

  /// 权限列表
  final RxList<String> authorityList = <String>[].obs;

  /// 访问令牌
  final RxString token = ''.obs;

  /// 刷新令牌
  final RxString refreshToken = ''.obs;

  /// 是否已登录
  final RxBool isLoggedIn = false.obs;

  /// 是否为超级管理员
  final RxBool isSuperAdmin = false.obs;

  // ==================== 初始化 ====================

  @override
  void onInit() {
    super.onInit();
    _loadStoredData();
  }

  /// 加载存储的数据
  void _loadStoredData() {
    try {
      // 加载认证数据
      final refreshToken = _storage.refreshToken;

      // 加载用户信息
      final userInfo = _storage.userInfo;
      if (userInfo != null) {
        user.value = UserInfo.fromJson(userInfo);
        isSuperAdmin.value = user.value?.superAdmin == 1;
      }

      Logger.info('用户状态数据加载完成');
    } on Exception catch (e) {
      Logger.error('加载用户状态数据失败: $e');
    }
  }

  // ==================== 用户信息管理 ====================

  /// 设置用户信息
  void setUser(UserInfo? userInfo) {
    user.value = userInfo;
    isSuperAdmin.value = userInfo?.superAdmin == 1;

    if (userInfo != null) {
      _storage.userInfo = userInfo.toJson();
      Logger.info('用户信息已更新: ${userInfo.username}');
    } else {
      _storage.userInfo = null;
      Logger.info('用户信息已清除');
    }
  }

  /// 更新用户信息
  void updateUser(Map<String, dynamic> updates) {
    final currentUser = user.value;
    if (currentUser != null) {
      final updatedUser = currentUser.copyWith(
        id: updates['id']?.toString(),
        superAdmin: updates['superAdmin'],
        username: updates['username'],
        realName: updates['realName'],
        gender: updates['gender'],
        mobile: updates['mobile'],
        email: updates['email'],
        avatar: updates['avatar'],
        orgName: updates['orgName'],
        postNameList: updates['postNameList'] != null
            ? List<String>.from(updates['postNameList'])
            : null,
        createTime: updates['createTime'],
      );
      setUser(updatedUser);
    }
  }

  // ==================== 权限管理 ====================

  /// 设置权限列表
  void setAuthorityList(List<String> authorities) {
    authorityList.value = authorities;
    Logger.info('权限列表已更新: ${authorities.length}个权限');
  }

  /// 添加权限
  void addAuthority(String authority) {
    if (!authorityList.contains(authority)) {
      authorityList.add(authority);
      Logger.info('权限已添加: $authority');
    }
  }

  /// 移除权限
  void removeAuthority(String authority) {
    authorityList.remove(authority);
    Logger.info('权限已移除: $authority');
  }

  /// 检查是否有指定权限
  bool hasAuthority(String authority) => authorityList.contains(authority);

  /// 检查是否为超级管理员
  bool get isAdmin => isSuperAdmin.value;

  // ==================== 认证管理 ====================

  /// 设置访问令牌
  void setToken(String? tokenValue) {
    _storage.accessToken = tokenValue;
  }

  /// 设置刷新令牌
  void setRefreshToken(String? refreshTokenValue) {
    _storage.refreshToken = refreshTokenValue;
  }

  /// 账号登录
  Future<void> accountLoginAction(Map<String, dynamic> loginForm) async {
    try {
      // 调用实际的登录API
      final authApi = Get.find<AuthApiService>();
      final response = await authApi.accountLogin(loginForm);



      // 处理登录响应
      if (response['code'] == 0 && response['data'] != null) {
        final data = response['data'] as Map<String, dynamic>;

        // 设置认证信息
        setToken(data['access_token']?.toString());
        setRefreshToken(data['refresh_token']?.toString());

        isLoggedIn.value = true;

        Logger.info('账号登录成功');
      } else {
        print(response);
      }
    } catch (e) {
      Logger.error('账号登录失败: $e');
      rethrow;
    }
  }

  /// 手机号登录
  Future<void> mobileLoginAction(Map<String, dynamic> loginForm) async {
    try {
      // 调用实际的手机号登录API
      final authApi = Get.find<AuthApiService>();
      final response = await authApi.mobileLogin(loginForm);

      // 处理登录响应
      if (response['code'] == 0 && response['data'] != null) {
        final data = response['data'] as Map<String, dynamic>;

        // 设置认证信息
        setToken(data['access_token']?.toString());
        setRefreshToken(data['refresh_token']?.toString());
        isLoggedIn.value = true;

        Logger.info('手机号登录成功');
      } else {
        throw Exception(response['msg'] ?? '登录失败');
      }
    } catch (e) {
      Logger.error('手机号登录失败: $e');
      rethrow;
    }
  }

  /// 第三方登录
  Future<void> thirdLoginAction(Map<String, dynamic> loginForm) async {
    try {
      // 调用实际的第三方登录API
      final authApi = Get.find<AuthApiService>();
      final response = await authApi.thirdLogin(loginForm);

      // 处理登录响应
      if (response['code'] == 0 && response['data'] != null) {
        final data = response['data'] as Map<String, dynamic>;

        // 设置认证信息
        setToken(data['access_token']?.toString());
        setRefreshToken(data['refresh_token']?.toString());
        isLoggedIn.value = true;

        Logger.info('第三方登录成功');
      } else {
        throw Exception(response['msg'] ?? '登录失败');
      }
    } catch (e) {
      Logger.error('第三方登录失败: $e');
      rethrow;
    }
  }

  /// 获取用户信息
  Future<void> getUserInfoAction() async {
    try {
      // 调用实际的获取用户信息API
      final userApi = Get.find<UserApiService>();
      final response = await userApi.getUserInfo();

      // 处理用户信息响应
      if (response['code'] == 0 && response['data'] != null) {
        final userData = response['data'] as Map<String, dynamic>;
        final userInfo = UserInfo.fromJson(userData);
        setUser(userInfo);
        Logger.info('用户信息获取完成');
      } else {
        throw Exception(response['msg'] ?? '获取用户信息失败');
      }
    } catch (e) {
      Logger.error('获取用户信息失败: $e');
      rethrow;
    }
  }

  /// 用户退出登录
  Future<void> logoutAction() async {
    try {
      // 调用实际的退出登录API
      final authApi = Get.find<AuthApiService>();
      await authApi.logout();

      // 清除所有状态
      setToken(null);
      setRefreshToken(null);
      setUser(null);
      setAuthorityList([]);

      isLoggedIn.value = false;
      isSuperAdmin.value = false;

      Logger.info('用户退出登录完成');
    } catch (e) {
      Logger.error('退出登录失败: $e');
      rethrow;
    }
  }

  // ==================== 便捷方法 ====================

  /// 获取当前用户ID
  String? get currentUserId => user.value?.id;

  /// 获取当前用户名
  String? get currentUsername => user.value?.username;

  /// 获取当前用户真实姓名
  String? get currentRealName => user.value?.realName;

  /// 获取当前用户头像
  String? get currentAvatar => user.value?.avatar;

  /// 检查是否已登录
  bool get isUserLoggedIn => isLoggedIn.value && token.value.isNotEmpty;

  /// 获取完整的用户信息JSON
  Map<String, dynamic>? get userInfoJson => user.value?.toJson();

  /// 获取权限列表副本
  List<String> get authorityListCopy => List.from(authorityList);

  @override
  void onClose() {
    // 清理资源
    super.onClose();
  }
}
