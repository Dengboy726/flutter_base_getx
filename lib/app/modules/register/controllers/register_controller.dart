import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/api_service.dart';
import '../../../routes/app_routes.dart';
import '../models/register_request_model.dart';
import '../models/register_response_model.dart';

/// * 注册控制器类
/// *
/// * 继承自GetxController，负责用户注册功能的业务逻辑管理
/// * 包括表单验证、状态管理、用户注册等
/// *
/// * 主要功能：
/// * - 用户注册验证
/// * - 表单状态管理
/// * - 密码安全处理
/// * - 服务条款确认
/// * - 注册状态保存
class RegisterController extends GetxController {
  // ==================== 表单控制器 ====================

  /// 用户名输入控制器
  /// 用于管理用户名输入框的状态和内容
  final usernameController = TextEditingController();

  /// 邮箱输入控制器
  /// 用于管理邮箱输入框的状态和内容
  final emailController = TextEditingController();

  /// 密码输入控制器
  /// 用于管理密码输入框的状态和内容
  final passwordController = TextEditingController();

  /// 确认密码输入控制器
  /// 用于管理确认密码输入框的状态和内容
  final confirmPasswordController = TextEditingController();

  /// API服务实例
  /// 使用懒加载方式获取，避免在控制器初始化时立即创建
  ApiService get _apiService => Get.find();

  /// 表单验证键
  /// 用于表单验证和状态管理
  final formKey = GlobalKey<FormState>();

  // ==================== 状态变量 ====================

  /// 加载状态
  /// 标识注册请求是否正在进行中
  final RxBool isLoading = false.obs;

  /// 密码可见性状态
  /// 控制密码输入框的显示/隐藏
  final RxBool isPasswordVisible = false.obs;

  /// 确认密码可见性状态
  /// 控制确认密码输入框的显示/隐藏
  final RxBool isConfirmPasswordVisible = false.obs;

  /// 同意服务条款状态
  /// 控制用户是否同意服务条款
  final RxBool agreeToTerms = false.obs;

  // ==================== 表单验证器 ====================

  /// 用户名验证器
  FormFieldValidator<String>? get validateUsername => (value) {
        if (value == null || value.isEmpty) {
          return 'register_username_empty'.tr;
        }
        if (value.length < 3) {
          return 'register_username_too_short'.tr;
        }
        return null;
      };

  /// 邮箱验证器
  FormFieldValidator<String>? get validateEmail => (value) {
        if (value == null || value.isEmpty) {
          return 'register_email_empty'.tr;
        }
        if (!GetUtils.isEmail(value)) {
          return 'register_email_invalid'.tr;
        }
        return null;
      };

  /// 密码验证器
  FormFieldValidator<String>? get validatePassword => (value) {
        if (value == null || value.isEmpty) {
          return 'register_password_empty'.tr;
        }
        if (value.length < 6) {
          return 'register_password_too_short'.tr;
        }
        return null;
      };

  /// 确认密码验证器
  FormFieldValidator<String>? get validateConfirmPassword => (value) {
        if (value == null || value.isEmpty) {
          return 'register_confirm_password_empty'.tr;
        }
        if (value != passwordController.text) {
          return 'register_password_not_match'.tr;
        }
        return null;
      };

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  /// 切换密码可见性
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  /// 切换确认密码可见性
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  /// 切换同意条款状态
  void toggleAgreeToTerms() {
    agreeToTerms.value = !agreeToTerms.value;
  }

  /// 注册方法
  Future<void> register() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (!agreeToTerms.value) {
      Get.snackbar(
        'warning'.tr,
        'register_agreement_not_checked'.tr,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    // 创建注册请求模型
    final registerRequest = RegisterRequestModel(
      username: usernameController.text,
      email: emailController.text,
      password: passwordController.text,
      confirmPassword: confirmPasswordController.text,
      agreeToTerms: agreeToTerms.value,
    );

    // 验证数据有效性
    if (!registerRequest.isValid) {
      final errorMessage = registerRequest.validationError;
      Get.snackbar(
        'error'.tr,
        errorMessage?.tr ?? 'validation_error'.tr,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      isLoading.value = false;
      return;
    }

    try {
      // 调用真实的注册API
      final response = await _apiService.post(
        '/auth/register',
        data: registerRequest.toApiMap(),
      );

      // 检查API响应是否成功
      if (response.success && response.data != null) {
        final registerResponse = response.data!;

        if (registerResponse.isRegistrationSuccessful) {
          // 注册成功
          Get.snackbar(
            'success'.tr,
            registerResponse.message.isNotEmpty
                ? registerResponse.message
                : 'register_success'.tr,
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          await Get.offAllNamed(AppRoutes.login); // 注册成功后跳转到登录页
        } else {
          // 注册失败
          Get.snackbar(
            'error'.tr,
            registerResponse.message.isNotEmpty
                ? registerResponse.message
                : 'register_failed'.tr,
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        // API调用失败
        Get.snackbar(
          'error'.tr,
          response.message.isNotEmpty ? response.message : 'register_failed'.tr,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } on Exception {
      // 网络错误或其他异常
      Get.snackbar(
        'error'.tr,
        'network_error'.tr,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// 跳转到登录页
  void goToLogin() {
    Get.offAllNamed(AppRoutes.login);
  }
}
