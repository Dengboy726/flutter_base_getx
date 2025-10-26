import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';

/// 登录页视图类
///
/// 继承自GetView，负责登录页的UI展示
class LoginView extends GetView<LoginController> {
  /// 构造函数
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 60.h),

                  // Logo和标题
                  RepaintBoundary(
                    child: _buildHeader(context),
                  ),

                  SizedBox(height: 48.h),

                  // 用户名输入框
                  _buildUsernameField(),

                  SizedBox(height: 16.h),

                  // 密码输入框
                  _buildPasswordField(),

                  SizedBox(height: 16.h),

                  // 记住密码和忘记密码
                  _buildRememberAndForgotSection(context),

                  SizedBox(height: 24.h),

                  // 登录按钮
                  _buildLoginButton(),

                  SizedBox(height: 24.h),

                  // 注册链接
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'login_no_account'.tr,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                        ),
                      ),
                      TextButton(
                        onPressed: controller.goToRegister,
                        child: Text(
                          'login_register'.tr,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );

  Widget _buildHeader(BuildContext context) => Center(
        child: Column(
          children: [
            Container(
              width: 80.w,
              height: 80.w,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: const Icon(Icons.flutter_dash, color: Colors.white),
            ),
            SizedBox(height: 24.h),
            Text(
              'app_name'.tr,
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.headlineMedium?.color,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'login_welcome'.tr,
              style: TextStyle(
                fontSize: 16.sp,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
      );

  /// 构建用户名输入框
  Widget _buildUsernameField() => TextFormField(
        controller: controller.usernameController,
        validator: controller.validateUsername,
        decoration: InputDecoration(
          labelText: 'login_username'.tr,
          prefixIcon: const Icon(Icons.person_outline),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );

  /// 构建密码输入框
  Widget _buildPasswordField() => Obx(
        () => TextFormField(
          controller: controller.passwordController,
          obscureText: !controller.isPasswordVisible.value,
          validator: controller.validatePassword,
          decoration: InputDecoration(
            labelText: 'login_password'.tr,
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                controller.isPasswordVisible.value
                    ? Icons.visibility
                    : Icons.visibility_off,
              ),
              onPressed: controller.togglePasswordVisibility,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        ),
      );

  /// 构建记住密码和忘记密码部分
  Widget _buildRememberAndForgotSection(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(
            () => Row(
              children: [
                Checkbox(
                  value: controller.rememberPassword.value,
                  onChanged: controller.onRememberChanged,
                ),
                Text(
                  'login_remember'.tr,
                  style: TextStyle(fontSize: 14.sp),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('忘记密码功能即将推出'),
                  behavior: SnackBarBehavior.floating,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Text(
              'login_forgot'.tr,
              style: TextStyle(
                fontSize: 14.sp,
                color: Get.theme.primaryColor,
              ),
            ),
          ),
        ],
      );

  /// 构建登录按钮
  Widget _buildLoginButton() => Obx(
        () => ElevatedButton(
          onPressed: controller.isLoading.value ? null : controller.login,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: controller.isLoading.value
              ? SizedBox(
                  height: 20.h,
                  width: 20.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                  ),
                )
              : Text(
                  'login_button'.tr,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      );
}
