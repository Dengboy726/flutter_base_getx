# Flutter GetX 开发规则指南

本文档基于项目中的 Cursor Rules 文件，为 Flutter GetX 项目提供完整的开发指南。

## 📋 规则文件概览

### 1. dart-code-quality.mdc
- **适用范围**: 所有Dart文件 (`*.dart`)
- **内容**: Dart代码质量和linter最佳实践
- **包含**: 文档注释标准、代码风格、单例模式、网络请求规范、错误处理、代码组织

### 2. flutter-getx-project-structure.mdc
- **适用范围**: 始终应用 (`alwaysApply: true`)
- **内容**: Flutter GetX项目结构和架构指南
- **包含**: 项目架构、核心目录结构、关键文件引用

### 3. flutter-ui-components.mdc
- **适用范围**: UI组件文件 (`*view*.dart`, `*page*.dart`)
- **内容**: Flutter UI组件和页面开发指南
- **包含**: 页面结构、主题使用、响应式设计、国际化、动画效果、状态管理、性能优化

### 4. getx-controllers.mdc
- **适用范围**: 控制器文件 (`*controller*.dart`, `*manager*.dart`)
- **内容**: GetX控制器和状态管理最佳实践
- **包含**: 控制器设计模式、单例模式实现、存储管理、主题管理、国际化、网络请求、错误处理、性能优化

### 5. service-layer.mdc
- **适用范围**: 服务层文件 (`*service*.dart`, `*manager*.dart`)
- **内容**: 服务层和工具类开发指南
- **包含**: 服务层设计、存储服务、网络服务、工具类设计、错误处理、性能优化

### 6. flutter-performance-optimization.mdc
- **适用范围**: UI和控制器文件 (`*view*.dart`, `*page*.dart`, `*controller*.dart`)
- **内容**: Flutter性能优化指南
- **包含**: UI性能优化、控制器性能优化、导航性能优化、内存管理优化、渲染性能优化、性能监控

## 🎯 规则体系特点

1. **全面覆盖**: 涵盖了项目的所有主要开发场景
2. **针对性强**: 每个规则文件都有明确的适用范围
3. **实用性强**: 基于实际项目开发经验
4. **结构清晰**: 从项目结构到具体实现都有详细指导
5. **避免重复**: 保持规则简洁，避免内容重复

## 🌐 网络请求规范

### 强制规则
- **必须使用 `ApiService` 进行所有网络请求**
- **禁止直接使用 `DioClient` 进行API调用**
- 使用 `ApiService.instance` 获取单例实例
- 通过 `ApiResponse<T>` 处理统一响应格式

### 最佳实践
```dart
// ✅ 正确做法
final response = await ApiService.instance.post('/auth/register', data: {
  'username': usernameController.text,
  'email': emailController.text,
  'password': passwordController.text,
});

if (response.success) {
  // 处理成功响应
  Get.snackbar('success'.tr, 'register_success'.tr);
} else {
  // 处理错误响应
  Get.snackbar('error'.tr, response.message);
}

// ❌ 错误做法
final response = await DioClient().post('/auth/register', data: {...});
```

## 🚀 性能优化规则详解

### UI性能优化
- **组件拆分**: 将复杂UI拆分为独立的私有方法，提高代码可维护性
- **RepaintBoundary**: 为静态内容添加RepaintBoundary，防止不必要重绘
- **表达式函数体**: 使用 `=>` 语法减少函数调用开销
- **主题访问优化**: 使用 `Get.theme` 替代 `Theme.of(context)` 避免context依赖

### 状态管理优化
- **Obx精确更新**: 使用Obx进行响应式UI更新，自动监听状态变化
- **GetBuilder精确更新**: 使用GetBuilder配合update(['id'])进行精确更新
- **避免不必要update**: Obx会自动监听，无需手动调用update()

### 导航性能优化
- **安全导航**: 使用Navigator.canPop()检查导航栈状态
- **异常处理**: 添加导航异常处理，避免应用卡死
- **异步优化**: 避免在异步操作中使用await进行导航

### 内存管理优化
- **资源释放**: 在onClose()方法中正确释放控制器资源
- **依赖注入**: 使用Get.lazyPut()进行懒加载
- **动画管理**: 在dispose中释放动画控制器

## 📁 文件位置

所有规则文件位于 `.cursor/rules/` 目录下，Cursor IDE 会自动加载这些规则并在开发过程中提供指导。