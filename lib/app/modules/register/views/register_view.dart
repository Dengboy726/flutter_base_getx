import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/register_controller.dart';

/// 注册页视图类
///
/// 继承自GetView，负责注册页的UI展示
class RegisterView extends GetView<RegisterController> {
  /// 构造函数
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text('register_title'.tr),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: controller.goToLogin,
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 24.h),

                  // 标题
                  RepaintBoundary(
                    child: _buildHeader(context),
                  ),

                  SizedBox(height: 32.h),

                  // 用户名输入框
                  _buildUsernameField(),

                  SizedBox(height: 16.h),

                  // 邮箱输入框
                  _buildEmailField(),

                  SizedBox(height: 16.h),

                  // 密码输入框
                  _buildPasswordField(),

                  SizedBox(height: 16.h),

                  // 确认密码输入框
                  _buildConfirmPasswordField(),

                  SizedBox(height: 16.h),

                  // 同意条款
                  _buildAgreementSection(),

                  SizedBox(height: 32.h),

                  // 注册按钮
                  _buildRegisterButton(),

                  SizedBox(height: 24.h),

                  // 登录链接
                  _buildLoginLink(context),
                ],
              ),
            ),
          ),
        ),
      );

  /// 构建标题部分
  Widget _buildHeader(BuildContext context) => Center(
        child: Column(
          children: [
            Text(
              'register_welcome'.tr,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.headlineLarge?.color,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'register_subtitle'.tr,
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
          labelText: 'register_username'.tr,
          hintText: 'register_username_hint'.tr,
          prefixIcon: const Icon(Icons.person_outline),
        ),
      );

  /// 构建邮箱输入框
  Widget _buildEmailField() => TextFormField(
        controller: controller.emailController,
        keyboardType: TextInputType.emailAddress,
        validator: controller.validateEmail,
        decoration: InputDecoration(
          labelText: 'register_email'.tr,
          hintText: 'register_email_hint'.tr,
          prefixIcon: const Icon(Icons.email_outlined),
        ),
      );

  /// 构建密码输入框
  Widget _buildPasswordField() => Obx(
        () => TextFormField(
          controller: controller.passwordController,
          obscureText: !controller.isPasswordVisible.value,
          validator: controller.validatePassword,
          decoration: InputDecoration(
            labelText: 'register_password'.tr,
            hintText: 'register_password_hint'.tr,
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                controller.isPasswordVisible.value
                    ? Icons.visibility
                    : Icons.visibility_off,
              ),
              onPressed: controller.togglePasswordVisibility,
            ),
          ),
        ),
      );

  /// 构建确认密码输入框
  Widget _buildConfirmPasswordField() => Obx(
        () => TextFormField(
          controller: controller.confirmPasswordController,
          obscureText: !controller.isConfirmPasswordVisible.value,
          validator: controller.validateConfirmPassword,
          decoration: InputDecoration(
            labelText: 'register_confirm_password'.tr,
            hintText: 'register_confirm_password_hint'.tr,
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                controller.isConfirmPasswordVisible.value
                    ? Icons.visibility
                    : Icons.visibility_off,
              ),
              onPressed: controller.toggleConfirmPasswordVisibility,
            ),
          ),
        ),
      );

  /// 构建同意条款部分
  Widget _buildAgreementSection() => Obx(
        () => Row(
          children: [
            Checkbox(
              value: controller.agreeToTerms.value,
              onChanged: (_) => controller.toggleAgreeToTerms(),
            ),
            Expanded(
              child: Text.rich(
                TextSpan(
                  text: 'register_agreement_prefix'.tr,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Get.theme.textTheme.bodyMedium?.color,
                  ),
                  children: [
                    TextSpan(
                      text: 'register_agreement_link'.tr,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Get.theme.primaryColor,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );

  /// 构建注册按钮
  Widget _buildRegisterButton() => Obx(
        () => ElevatedButton(
          onPressed: controller.isLoading.value ? null : controller.register,
          child: controller.isLoading.value
              ? SizedBox(
                  width: 20.w,
                  height: 20.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                  ),
                )
              : Text(
                  'register_button'.tr,
                  style: TextStyle(fontSize: 16.sp),
                ),
        ),
      );

  /// 构建登录链接
  Widget _buildLoginLink(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'register_have_account'.tr,
            style: TextStyle(
              fontSize: 14.sp,
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
          TextButton(
            onPressed: controller.goToLogin,
            child: Text(
              'register_login'.tr,
              style: TextStyle(
                fontSize: 14.sp,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
        ],
      );
}
