import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/security/sm_crypto.dart' show SmCryptoUtils;
import '../../../core/storage/storage_manager.dart';
import '../../../core/utils/logger.dart';
import '../../../data/controllers/user_controller.dart';
import '../../../data/models/auth_response.dart';
import '../../../data/servises/auth_api.dart';
import '../../../routes/app_routes.dart';

/// 登录控制器类
///
/// 继承自GetxController，负责用户登录功能的业务逻辑管理
class LoginController extends GetxController {
  /// 认证API服务实例
  /// 用于处理用户登录相关的网络请求
  AuthApiService get _authApiService => Get.find<AuthApiService>();
  UserController get _userController => Get.find<UserController>();

  /// 存储管理器实例
  /// 用于保存和读取用户登录信息
  final StorageManager _storage = StorageManager();

  // ==================== 表单控制器 ====================

  /// 用户名输入控制器
  /// 用于管理用户名输入框的状态和内容
  final usernameController = TextEditingController();

  /// 密码输入控制器
  /// 用于管理密码输入框的状态和内容
  final passwordController = TextEditingController();

  /// 表单验证键
  /// 用于表单验证和状态管理
  final formKey = GlobalKey<FormState>();

  // ==================== 状态变量 ====================

  /// 加载状态
  /// 标识登录请求是否正在进行中
  final RxBool isLoading = false.obs;

  /// 密码可见性状态
  /// 控制密码输入框的显示/隐藏
  final RxBool isPasswordVisible = false.obs;

  /// 记住密码状态
  /// 控制是否保存用户密码
  final RxBool rememberPassword = false.obs;

  /// 记住密码状态变化回调
  ValueChanged<bool?>? get onRememberChanged => (value) {
        rememberPassword.value = value ?? false;
      };

  /// 密码验证器
  FormFieldValidator<String>? get validatePassword => (value) {
        if (value == null || value.isEmpty) {
          return 'login_password_required'.tr;
        }
        if (value.length < 5) {
          return 'login_password_length'.tr;
        }
        return null;
      };

  /// 用户名验证器
  FormFieldValidator<String>? get validateUsername => (value) {
        if (value == null || value.isEmpty) {
          return 'login_username_required'.tr;
        }
        return null;
      };

  @override
  void onInit() {
    super.onInit();
    Logger.info('LoginController: onInit called');

    // 性能监控：记录AuthApiService获取时间
    final stopwatch = Stopwatch()..start();
    try {
      stopwatch.stop();
      Logger.info(
        'AuthApiService obtained in ${stopwatch.elapsedMilliseconds}ms',
      );
    } on Exception catch (e) {
      stopwatch.stop();
      Logger.error(
        'AuthApiService not available: $e (${stopwatch.elapsedMilliseconds}ms)',
      );
    }

    _loadSavedCredentials();
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _loadSavedCredentials() {
    final savedUsername = _storage.savedUsername;
    final savedPassword = _storage.savedPassword;
    final isRemembered = _storage.rememberPassword;

    if (savedUsername != null) {
      usernameController.text = savedUsername;
    }
    if (savedPassword != null && isRemembered) {
      passwordController.text = savedPassword;
      rememberPassword.value = true;
    }

    Logger.info('已加载保存的凭据', tag: 'LOGIN');
  }

  /// 校验用户名是否为空

  /// 切换密码显示/隐藏状态
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  /// 切换记住密码状态
  void toggleRememberPassword() {
    rememberPassword.value = !rememberPassword.value;
  }

  /// 执行用户登录
  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;
    Logger.logUserAction(
      'login_attempt',
      data: {
        'username': usernameController.text,
        'remember_password': rememberPassword.value,
      },
    );

    try {
      // 调用真实的登录API
      final response = await _authApiService.accountLogin({
        'username': usernameController.text,
        'password': SmCryptoUtils.sm2Encrypt(passwordController.text),
      });


      Logger.info(response);

      if (response.success && response.data != null) {
        final authResponse = response.data!;

        if (rememberPassword.value) {
          _storage.savedUsername = usernameController.text;
          _storage.savedPassword = passwordController.text;
          _storage.rememberPassword = true;
        } else {
          _storage.savedUsername = null;
          _storage.savedPassword = null;
          _storage.rememberPassword = false;
        }

        Logger.logUserAction(
          'login_success',
          data: {
            'username': usernameController.text,
            'remember_password': rememberPassword.value,
          },
        );

        Get.snackbar(
          'success'.tr,
          'login_success'.tr,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        await Get.offAllNamed(
          AppRoutes.tabbar,
        );
      } else {
        Logger.warning('登录失败: ${response.message}');

        Get.snackbar(
          'error'.tr,
          response.message.isNotEmpty ? response.message : 'login_failed'.tr,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } on Exception catch (e) {
      Logger.error(
        '登录失败',
        tag: 'LOGIN',
        error: e,
      );
      Get.snackbar(
        'error'.tr,
        'login_failed'.tr,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// 跳转到注册页面
  void goToRegister() {
    Get.toNamed(
      AppRoutes.register,
    );
  }

  /// 处理忘记密码功能
  void forgotPassword() {
    Logger.info('forgotPassword method called');

    // 显示忘记密码提示对话框
    Get.dialog(
      AlertDialog(
        title: const Text('提示'),
        content: const Text('忘记密码功能即将推出'),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('确定'),
          ),
        ],
      ),
    );

    Logger.info('forgotPassword dialog shown');
  }
}
