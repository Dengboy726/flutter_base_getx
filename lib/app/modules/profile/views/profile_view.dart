import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../data/controllers/language_controller.dart';
import '../controllers/profile_controller.dart';

/// 财务管理个人中心视图类
///
/// 采用现代化财务管理应用设计风格
/// 包含用户信息、财务概览、设置选项等功能
class ProfileView extends GetView<ProfileController> {
  /// 构造函数
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              // 顶部用户信息区域
              _buildUserHeader(context),

              // 财务概览卡片
              _buildFinancialOverview(context),

              // 快速操作区域
              _buildQuickActions(context),

              // 设置选项
              _buildSettingsSection(context),

              // 其他选项
              _buildOtherOptions(context),

              SizedBox(height: 100.h), // 底部留白
            ],
          ),
        ),
      );

  /// 构建用户头部信息
  Widget _buildUserHeader(BuildContext context) => Container(
        padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 30.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).primaryColor,
              Theme.of(context).primaryColor.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                // 用户头像
                Obx(
                  () => Container(
                    width: 80.w,
                    height: 80.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Theme.of(context).cardColor,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 37.r,
                      backgroundColor: Colors.white,
                      backgroundImage: controller.avatar.value.isNotEmpty
                          ? NetworkImage(controller.avatar.value)
                          : null,
                      child: controller.avatar.value.isEmpty
                          ? Icon(
                              Icons.person,
                              size: 40.w,
                              color: Theme.of(context).primaryColor,
                            )
                          : null,
                    ),
                  ),
                ),

                SizedBox(width: 16.w),

                // 用户信息
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                        () => Text(
                          controller.username.value,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Obx(
                        () => Text(
                          controller.email.value,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.color,
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          'Premium Member',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color:
                                Theme.of(context).textTheme.labelSmall?.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 设置按钮
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: const Icon(
                    Icons.settings,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  /// 构建财务概览
  Widget _buildFinancialOverview(BuildContext context) => Container(
        margin: EdgeInsets.all(20.w),
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Financial Overview',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.headlineSmall?.color,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View Details',
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: _buildFinancialCard(
                    context,
                    'Total Assets',
                    r'$45,230.50',
                    Icons.account_balance_wallet,
                    Colors.green,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: _buildFinancialCard(
                    context,
                    'Monthly Income',
                    r'$8,500.00',
                    Icons.trending_up,
                    Colors.blue,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _buildFinancialCard(
                    context,
                    'Monthly Expenses',
                    r'$3,200.00',
                    Icons.trending_down,
                    Colors.orange,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: _buildFinancialCard(
                    context,
                    'Savings Rate',
                    '62.4%',
                    Icons.savings,
                    Colors.purple,
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  /// 构建财务卡片
  Widget _buildFinancialCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) =>
      Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20.w, color: color),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      );

  /// 构建快速操作区域
  Widget _buildQuickActions(BuildContext context) => Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.headlineSmall?.color,
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _buildActionCard(
                    context,
                    'Edit Profile',
                    Icons.edit,
                    Colors.blue,
                    controller.goToPersonalCenter,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildActionCard(
                    context,
                    'Security',
                    Icons.security,
                    Colors.red,
                    controller.goToSecurity,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildActionCard(
                    context,
                    'Help',
                    Icons.help,
                    Colors.orange,
                    controller.goToHelp,
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  /// 构建操作卡片
  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(icon, color: color, size: 24.w),
              ),
              SizedBox(height: 8.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );

  /// 构建设置选项
  Widget _buildSettingsSection(BuildContext context) => Container(
        margin: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Settings',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.headlineSmall?.color,
              ),
            ),
            SizedBox(height: 16.h),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildSettingsTile(
                    context,
                    icon: Icons.person_outline,
                    title: 'Personal Information',
                    subtitle: 'Manage your profile details',
                    onTap: controller.goToPersonalCenter,
                  ),
                  _buildDivider(),
                  Obx(
                    () => _buildSettingsTile(
                      context,
                      icon: Icons.language,
                      title: 'Language',
                      subtitle: _getCurrentLanguageText(),
                      onTap: controller.goToLanguageSettings,
                    ),
                  ),
                  _buildDivider(),
                  _buildSettingsTile(
                    context,
                    icon: Icons.notifications_outlined,
                    title: 'Notifications',
                    subtitle: 'Manage notification preferences',
                    onTap: controller.goToNotifications,
                  ),
                  _buildDivider(),
                  _buildSettingsTile(
                    context,
                    icon: Icons.palette,
                    title: 'Theme',
                    subtitle: 'Choose your preferred theme',
                    onTap: controller.goToThemeSettings,
                  ),
                  _buildDivider(),
                  _buildSettingsTile(
                    context,
                    icon: Icons.security,
                    title: 'Security & Privacy',
                    subtitle: 'Password, 2FA, and privacy settings',
                    onTap: controller.goToSecurity,
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  /// 构建其他选项
  Widget _buildOtherOptions(BuildContext context) => Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Other',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.headlineSmall?.color,
              ),
            ),
            SizedBox(height: 16.h),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildSettingsTile(
                    context,
                    icon: Icons.help_outline,
                    title: 'Help & Support',
                    subtitle: 'Get help and contact support',
                    onTap: controller.goToHelp,
                  ),
                  _buildDivider(),
                  _buildSettingsTile(
                    context,
                    icon: Icons.info_outline,
                    title: 'About',
                    subtitle: 'App version and information',
                    onTap: controller.goToAbout,
                  ),
                  _buildDivider(),
                  _buildSettingsTile(
                    context,
                    icon: Icons.logout,
                    title: 'Sign Out',
                    subtitle: 'Sign out of your account',
                    onTap: controller.logout,
                    isDestructive: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  /// 构建设置选项
  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) =>
      Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: isDestructive
                        ? Colors.red.withValues(alpha: 0.1)
                        : Theme.of(context).primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    icon,
                    color: isDestructive
                        ? Colors.red
                        : Theme.of(context).primaryColor,
                    size: 20.w,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: isDestructive
                              ? Colors.red
                              : Theme.of(context).textTheme.titleMedium?.color,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16.w,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ],
            ),
          ),
        ),
      );

  /// 构建分割线
  Widget _buildDivider() => Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        height: 1,
        color: Colors.grey[200],
      );

  /// 获取当前语言文本
  String _getCurrentLanguageText() {
    final languageController = Get.find<LanguageController>();
    if (languageController.isChinese.value) {
      return 'Chinese';
    } else {
      return 'English';
    }
  }
}
