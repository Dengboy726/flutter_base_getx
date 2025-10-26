import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

/// 设置页视图类
///
/// 继承自GetView，负责设置页的UI展示
class SettingsView extends GetView<SettingsController> {
  /// 构造函数
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text('settings'.tr),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          foregroundColor: Theme.of(context).textTheme.titleLarge?.color,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 主题设置
              _buildSectionTitle('theme_settings'.tr),
              SizedBox(height: 16.h),
              _buildThemeSection(),
              SizedBox(height: 32.h),

              // 语言设置
              _buildSectionTitle('language_settings'.tr),
              SizedBox(height: 16.h),
              _buildLanguageSection(),
              SizedBox(height: 32.h),

              // 缓存测试
              _buildSectionTitle('cache_test'.tr),
              SizedBox(height: 16.h),
              _buildCacheTestSection(),
            ],
          ),
        ),
      );

  Widget _buildSectionTitle(String title) => Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          color: Get.theme.primaryColor,
        ),
      );

  Widget _buildThemeSection() => DecoratedBox(
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: controller.themeOptions.map((option) {
            final mode = option['mode'] as ThemeMode;
            final icon = option['icon'] as IconData;
            final isSelected = controller.isCurrentTheme(
              mode,
            );

            return ListTile(
              leading: Icon(
                icon,
                color: isSelected
                    ? Get.theme.primaryColor
                    : Get.theme.iconTheme.color,
              ),
              title: Text(
                controller.getThemeName(mode),
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? Get.theme.primaryColor : null,
                ),
              ),
              trailing: isSelected
                  ? Icon(
                      Icons.check_circle,
                      color: Get.theme.primaryColor,
                    )
                  : null,
              onTap: () => controller.changeTheme(mode),
            );
          }).toList(),
        ),
      );

  Widget _buildLanguageSection() => DecoratedBox(
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: controller.languageOptions.map((option) {
            final code = option['code'] as String;
            final name = option['name'] as String;
            final flag = option['flag'] as String;
            final isSelected = controller.isCurrentLanguage(
              code,
            );

            return ListTile(
              leading: Text(
                flag,
                style: TextStyle(fontSize: 24.sp),
              ),
              title: Text(
                name,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? Get.theme.primaryColor : null,
                ),
              ),
              trailing: isSelected
                  ? Icon(
                      Icons.check_circle,
                      color: Get.theme.primaryColor,
                    )
                  : null,
              onTap: () => controller.changeLanguage(code),
            );
          }).toList(),
        ),
      );

  Widget _buildCacheTestSection() => Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'cache_test_description'.tr,
              style: TextStyle(
                fontSize: 14.sp,
                color: Get.theme.textTheme.bodyMedium?.color,
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Get.snackbar(
                        'test_completed'.tr,
                        'restart_app_to_test_cache'.tr,
                        snackPosition: SnackPosition.TOP,
                        backgroundColor: Get.theme.primaryColor,
                        colorText: Colors.white,
                      );
                    },
                    child: Text('test_cache'.tr),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // 显示当前设置
                      Get.dialog(
                        AlertDialog(
                          title: Text('current_settings'.tr),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${'theme'.tr}: ${controller.currentThemeMode}',
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                '${'language'.tr}: '
                                '${controller.currentLocale.languageCode}',
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: Get.back,
                              child: Text('close'.tr),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('view_settings'.tr),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
}
