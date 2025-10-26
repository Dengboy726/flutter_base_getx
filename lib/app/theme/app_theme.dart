import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 应用主题配置类
///
/// 提供浅色和深色两套主题配置
/// 遵循 Material 3 设计规范
abstract class AppTheme {
  /// 私有构造函数，防止实例化
  AppTheme._();

  // ==================== 品牌色配置 ====================

  /// 主色调：应用的主要品牌色
  /// 用于按钮、链接、重要元素等
  static const Color primaryColor = Color(0xFF2196F3);

  // ==================== 文字颜色配置 ====================

  /// 主要文字颜色：用于标题和重要文本
  static const Color textPrimary = Color(0xFF212121);

  /// 次要文字颜色：用于描述性文本
  static const Color textSecondary = Color(0xFF757575);

  /// 深色主题主要文字颜色
  static const Color darkTextPrimary = Color(0xFFEAEAEA);

  /// 深色主题次要文字颜色
  static const Color darkTextSecondary = Color(0xFFA1A1A1);

  // ==================== 背景和表面颜色配置 ====================

  /// 浅色主题背景色
  static const Color backgroundColor = Color(0xFFF5F5F5);

  /// 浅色主题表面色（卡片背景）
  static const Color surfaceColor = Color(0xFFFFFFFF);

  /// 深色主题背景色
  static const Color darkBackground = Color(0xFF1D1D28);

  /// 深色主题表面色（卡片背景）
  static const Color darkSurface = Color(0xFF232634);

  /// 深色主题表面变体色
  static const Color darkSurfaceVariant = Color(0xFF1F1F1F);

  // ==================== 边框和分割线颜色配置 ====================

  /// 浅色主题分割线颜色
  static const Color dividerColor = Color(0xFFE0E0E0);

  /// 深色主题分割线颜色
  static const Color darkDivider = Color(0xFF2C2C2C);

  // ==================== 状态颜色配置 ====================

  /// 错误状态颜色
  static const Color errorColor = Color(0xFFE53E3E);

  // ==================== 浅色主题配置 ====================

  /// 浅色主题配置
  ///
  /// 提供明亮、清晰的用户界面体验
  /// 适用于日间使用和明亮环境
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true, // 启用 Material 3 设计
        brightness: Brightness.light, // 设置为浅色模式
        primaryColor: primaryColor, // 主色调
        scaffoldBackgroundColor: backgroundColor, // 脚手架背景色
        cardColor: surfaceColor, // 卡片背景色
        appBarTheme: AppBarTheme(
          backgroundColor: surfaceColor, // 应用栏背景色
          foregroundColor: textPrimary, // 应用栏前景色
          elevation: 0, // 无阴影
          centerTitle: true, // 标题居中
          titleTextStyle: TextStyle(
            color: textPrimary, // 标题颜色
            fontSize: 18.sp, // 标题字体大小
            fontWeight: FontWeight.w600, // 标题字体粗细
          ),
        ),
        // 文字主题配置
        // 定义应用中所有文字的基础样式
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: textPrimary, fontSize: 16.sp), // 大号正文文字
          bodyMedium: TextStyle(color: textPrimary, fontSize: 14.sp), // 中号正文文字
          bodySmall: TextStyle(color: textSecondary, fontSize: 12.sp), // 小号正文文字
        ),
        // 按钮主题配置
        // 定义所有 ElevatedButton 的统一样式
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor, // 按钮背景色
            foregroundColor: Colors.white, // 按钮文字色
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 12.h,
            ), // 按钮内边距
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r), // 按钮圆角
            ),
          ),
        ),
        // 输入框装饰主题配置
        // 定义所有输入框的统一样式
        inputDecorationTheme: InputDecorationTheme(
          filled: true, // 填充背景
          fillColor: surfaceColor, // 填充颜色
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r), // 输入框圆角
            borderSide: const BorderSide(color: dividerColor), // 边框颜色
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r), // 聚焦时圆角
            borderSide: const BorderSide(
              color: primaryColor,
              width: 2,
            ), // 聚焦时边框
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h), // 内容内边距
        ),
        // 卡片主题配置
        // 定义所有卡片的统一样式
        cardTheme: CardThemeData(
          color: surfaceColor, // 卡片背景色
          elevation: 2, // 卡片阴影
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r), // 卡片圆角
          ),
        ),
        // 分割线主题配置
        // 定义所有分割线的统一样式
        dividerTheme: const DividerThemeData(
          color: dividerColor, // 分割线颜色
          thickness: 1, // 分割线粗细
        ),
      );

  // ==================== 深色主题配置 ====================

  /// 深色主题配置
  ///
  /// 提供舒适、护眼的用户界面体验
  /// 适用于夜间使用和暗光环境
  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true, // 启用 Material 3 设计
        brightness: Brightness.dark, // 设置为深色模式
        primaryColor: primaryColor, // 主色调
        scaffoldBackgroundColor: darkBackground, // 脚手架背景色（深色）
        cardColor: darkSurface, // 卡片背景色（深色）
        appBarTheme: AppBarTheme(
          backgroundColor: darkSurfaceVariant, // 应用栏背景色（深色）
          foregroundColor: darkTextPrimary, // 应用栏前景色（浅色）
          elevation: 0, // 无阴影
          centerTitle: true, // 标题居中
          titleTextStyle: TextStyle(
            color: darkTextPrimary, // 标题颜色（浅色）
            fontSize: 18.sp, // 标题字体大小
            fontWeight: FontWeight.w600, // 标题字体粗细
          ),
        ),
        // 文字主题配置
        // 定义深色主题中所有文字的基础样式
        textTheme: TextTheme(
          bodyLarge: TextStyle(
            color: darkTextPrimary,
            fontSize: 16.sp,
          ), // 大号正文文字（浅色）
          bodyMedium: TextStyle(
            color: darkTextPrimary,
            fontSize: 14.sp,
          ), // 中号正文文字（浅色）
          bodySmall: TextStyle(
            color: darkTextSecondary,
            fontSize: 12.sp,
          ), // 小号正文文字（浅灰色）
        ),
        // 按钮主题配置
        // 定义深色主题中所有 ElevatedButton 的统一样式
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor, // 按钮背景色
            foregroundColor: Colors.white, // 按钮文字色
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 12.h,
            ), // 按钮内边距
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r), // 按钮圆角
            ),
          ),
        ),
        // 输入框装饰主题配置
        // 定义深色主题中所有输入框的统一样式
        inputDecorationTheme: InputDecorationTheme(
          filled: true, // 填充背景
          fillColor: darkSurface, // 填充颜色（深色）
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r), // 输入框圆角
            borderSide: const BorderSide(color: darkDivider), // 边框颜色（深色）
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r), // 聚焦时圆角
            borderSide: const BorderSide(
              color: primaryColor,
              width: 2,
            ), // 聚焦时边框
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h), // 内容内边距
        ),
        // 卡片主题配置
        // 定义深色主题中所有卡片的统一样式
        cardTheme: CardThemeData(
          color: darkSurface, // 卡片背景色（深色）
          elevation: 1, // 卡片阴影（较浅）
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r), // 卡片圆角
          ),
        ),
        // 分割线主题配置
        // 定义深色主题中所有分割线的统一样式
        dividerTheme: const DividerThemeData(
          color: darkDivider, // 分割线颜色（深色）
          thickness: 1, // 分割线粗细
        ),
      );
}
