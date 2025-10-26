# 使用说明 - Base Flutter GetX

本文档详细介绍了如何使用Base Flutter GetX项目脚手架进行开发。

## 📋 目录

- [项目结构](#项目结构)
- [开发指南](#开发指南)
- [模块开发](#模块开发)
- [状态管理](#状态管理)
- [网络请求](#网络请求)
- [本地存储](#本地存储)
- [主题配置](#主题配置)
- [国际化](#国际化)
- [测试](#测试)
- [部署](#部署)

## 🏗️ 项目结构

### 核心目录结构

```
lib/
├── app/
│   ├── core/                    # 核心功能模块
│   │   ├── cache/               # 缓存管理
│   │   ├── constants/           # 常量定义
│   │   ├── database/            # 数据库管理
│   │   ├── deeplink/            # 深度链接
│   │   ├── error/               # 错误处理
│   │   ├── network/             # 网络请求
│   │   ├── notification/        # 推送通知
│   │   ├── performance/         # 性能监控
│   │   ├── permission/          # 权限管理
│   │   ├── security/            # 安全管理
│   │   ├── storage/             # 存储管理
│   │   └── utils/               # 工具类
│   ├── modules/                 # 业务模块
│   │   ├── home/               # 首页模块
│   │   ├── login/              # 登录模块
│   │   ├── message/            # 消息模块
│   │   ├── profile/            # 个人中心模块
│   │   ├── register/           # 注册模块
│   │   ├── settings/           # 设置模块
│   │   ├── splash/             # 启动页模块
│   │   └── tabbar/             # 底部导航模块
│   ├── routes/                 # 路由配置
│   ├── shared/                 # 共享组件
│   ├── theme/                  # 主题配置
│   └── translations/           # 国际化配置
├── assets/                     # 资源文件
└── main.dart                   # 应用入口
```

### 模块结构

每个业务模块都遵循GetX Pattern：

```
module_name/
├── bindings/                   # 依赖注入
│   └── module_name_binding.dart
├── controllers/                # 控制器
│   └── module_name_controller.dart
├── models/                     # 数据模型
├── providers/                  # 数据提供者
└── views/                      # 视图
    └── module_name_view.dart
```

## 🚀 开发指南

### 1. 环境配置

确保开发环境满足以下要求：

```bash
# Flutter版本
flutter --version
# Flutter 3.37.0-0.1.pre • channel beta

# Dart版本
dart --version
# Dart SDK version: 3.10.0
```

### 2. 项目初始化

```bash
# 克隆项目
git clone <repository-url>
cd base_flutter_getx

# 安装依赖
flutter pub get

# 检查代码质量
flutter analyze

# 运行项目
flutter run
```

### 3. 代码规范

项目使用以下代码规范：

- **命名规范**: 使用驼峰命名法
- **文件组织**: 按功能模块组织文件
- **注释规范**: 使用Dart文档注释
- **代码格式**: 使用`dart format`格式化代码

## 📱 模块开发

### 创建新模块

1. **创建模块目录结构**

```bash
mkdir -p lib/app/modules/new_module/{bindings,controllers,models,providers,views}
```

2. **创建控制器**

```dart
// lib/app/modules/new_module/controllers/new_module_controller.dart
import 'package:get/get.dart';

class NewModuleController extends GetxController {
  // 响应式变量
  final RxString title = ''.obs;
  final RxBool isLoading = false.obs;
  
  // 初始化
  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }
  
  // 初始化数据
  void _initializeData() {
    title.value = 'New Module';
  }
  
  // 更新标题
  void updateTitle(String newTitle) {
    title.value = newTitle;
  }
  
  // 设置加载状态
  void setLoading(bool loading) {
    isLoading.value = loading;
  }
}
```

3. **创建视图**

```dart
// lib/app/modules/new_module/views/new_module_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/new_module_controller.dart';

class NewModuleView extends GetView<NewModuleController> {
  const NewModuleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.title.value)),
      ),
      body: Obx(() => controller.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : _buildContent()),
    );
  }
  
  Widget _buildContent() {
    return const Center(
      child: Text('New Module Content'),
    );
  }
}
```

4. **创建绑定**

```dart
// lib/app/modules/new_module/bindings/new_module_binding.dart
import 'package:get/get.dart';
import '../controllers/new_module_controller.dart';

class NewModuleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewModuleController>(() => NewModuleController());
  }
}
```

5. **添加路由**

```dart
// lib/app/routes/app_pages.dart
import 'package:get/get.dart';
import '../modules/new_module/bindings/new_module_binding.dart';
import '../modules/new_module/views/new_module_view.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.NEW_MODULE,
      page: () => const NewModuleView(),
      binding: NewModuleBinding(),
    ),
  ];
}
```

### 数据模型

创建数据模型类：

```dart
// lib/app/modules/new_module/models/user_model.dart
class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatar;
  
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
  });
  
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      avatar: json['avatar'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
    };
  }
}
```

## 🔄 状态管理

### GetX状态管理

项目使用GetX进行状态管理，支持以下特性：

- **响应式变量**: 使用`.obs`创建响应式变量
- **控制器**: 继承`GetxController`管理状态
- **依赖注入**: 使用`Get.put()`、`Get.lazyPut()`等
- **路由管理**: 使用`Get.to()`、`Get.off()`等

### 状态管理最佳实践

1. **控制器生命周期**

```dart
class ExampleController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    // 初始化逻辑
  }
  
  @override
  void onReady() {
    super.onReady();
    // 准备完成后的逻辑
  }
  
  @override
  void onClose() {
    // 清理资源
    super.onClose();
  }
}
```

2. **响应式变量**

```dart
class ExampleController extends GetxController {
  // 基本类型
  final RxString name = ''.obs;
  final RxInt count = 0.obs;
  final RxBool isLoading = false.obs;
  
  // 对象类型
  final Rx<UserModel?> user = Rx<UserModel?>(null);
  final RxList<String> items = <String>[].obs;
  
  // 计算属性
  String get displayName => name.value.isEmpty ? 'Guest' : name.value;
  
  // 更新方法
  void updateName(String newName) {
    name.value = newName;
  }
}
```

3. **依赖注入**

```dart
// 立即注入
Get.put<ExampleController>(ExampleController());

// 懒加载注入
Get.lazyPut<ExampleController>(() => ExampleController());

// 获取实例
final controller = Get.find<ExampleController>();

// 删除实例
Get.delete<ExampleController>();
```

## 🌐 网络请求

### Dio配置

项目使用Dio进行网络请求，已配置拦截器和错误处理：

```dart
// 基本请求
final response = await ApiService.instance.get('/api/users');

// POST请求
final response = await ApiService.instance.post(
  '/api/login',
  data: {'username': 'user', 'password': 'pass'},
);

// 文件上传
final response = await ApiService.instance.uploadFile(
  '/api/upload',
  file: file,
  onProgress: (progress) {
    print('Upload progress: ${progress * 100}%');
  },
);
```

### 网络请求最佳实践

1. **错误处理**

```dart
try {
  final response = await ApiService.instance.get('/api/data');
  // 处理成功响应
} catch (e) {
  if (e is DioException) {
    // 处理网络错误
    ErrorHandler.handleError(e, e.stackTrace);
  }
}
```

2. **请求拦截器**

```dart
// 自动添加认证头
dio.interceptors.add(InterceptorsWrapper(
  onRequest: (options, handler) {
    final token = StorageManager.instance.authToken;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  },
));
```

## 💾 本地存储

### StorageManager使用

```dart
// 获取存储管理器
final storage = StorageManager.instance;

// 保存用户信息
storage.userInfo = {
  'id': '123',
  'name': 'John Doe',
  'email': 'john@example.com',
};

// 保存认证令牌
storage.authToken = 'your_token_here';

// 检查登录状态
if (storage.isLoginValid()) {
  // 用户已登录
}

// 清除用户数据
storage.clearUserData();
```

### 数据持久化

```dart
// 保存设置
storage.setString('theme_mode', 'dark');
storage.setBool('notifications_enabled', true);
storage.setInt('font_size', 16);

// 读取设置
final themeMode = storage.getString('theme_mode');
final notificationsEnabled = storage.getBool('notifications_enabled');
final fontSize = storage.getInt('font_size');
```

## 🎨 主题配置

### 主题切换

```dart
// 获取主题管理器
final themeManager = Get.find<ThemeManager>();

// 切换主题
themeManager.setThemeMode(ThemeMode.dark);
themeManager.setThemeMode(ThemeMode.light);
themeManager.setThemeMode(ThemeMode.system);

// 获取当前主题
final currentTheme = themeManager.themeMode;
```

### 自定义主题

```dart
// 创建自定义主题
final customTheme = ThemeData(
  primarySwatch: Colors.blue,
  brightness: Brightness.light,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
  ),
);

// 应用自定义主题
themeManager.setCustomTheme(customTheme);
```

## 🌍 国际化

### 添加新语言

1. **创建语言文件**

```json
// assets/languages/zh_CN.json
{
  "app_name": "应用名称",
  "welcome": "欢迎使用",
  "login": "登录",
  "register": "注册"
}
```

```json
// assets/languages/en_US.json
{
  "app_name": "App Name",
  "welcome": "Welcome",
  "login": "Login",
  "register": "Register"
}
```

2. **使用翻译**

```dart
// 在代码中使用翻译
Text('welcome'.tr)
Text('login'.tr)

// 带参数的翻译
Text('welcome_user'.trParams({'name': 'John'}))
```

3. **切换语言**

```dart
// 获取语言控制器
final languageController = Get.find<LanguageController>();

// 切换语言
languageController.changeLanguage('zh_CN');
languageController.changeLanguage('en_US');
```

## 🧪 测试

### 单元测试

```dart
// test/unit/storage_manager_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage/get_storage.dart';
import 'package:base_flutter_getx/app/core/storage/storage_manager.dart';

void main() {
  group('StorageManager Tests', () {
    late StorageManager storageManager;
    
    setUp(() {
      GetStorage.init();
      storageManager = StorageManager.instance;
    });
    
    tearDown(() {
      GetStorage.init();
    });
    
    test('should save and retrieve user info', () {
      // 测试保存用户信息
      final userInfo = {'name': 'John', 'email': 'john@example.com'};
      storageManager.userInfo = userInfo;
      
      // 验证用户信息
      expect(storageManager.userInfo, equals(userInfo));
    });
  });
}
```

### 运行测试

```bash
# 运行所有测试
flutter test

# 运行特定测试文件
flutter test test/unit/storage_manager_test.dart

# 生成测试覆盖率报告
flutter test --coverage
```

## 🚀 部署

### Android部署

```bash
# 构建APK
flutter build apk --release

# 构建AAB（Google Play）
flutter build appbundle --release

# 构建特定架构
flutter build apk --target-platform android-arm64 --release
```

### iOS部署

```bash
# 构建iOS应用
flutter build ios --release

# 构建IPA文件
flutter build ipa --release
```

### 环境配置

```dart
// lib/app/core/constants/api_constants.dart
class ApiConstants {
  static String getBaseUrl() {
    switch (Environment.current) {
      case Environment.development:
        return 'https://dev-api.example.com';
      case Environment.staging:
        return 'https://staging-api.example.com';
      case Environment.production:
        return 'https://api.example.com';
    }
  }
}
```

## 📊 性能优化

### 性能监控

```dart
// 获取性能监控器
final monitor = PerformanceMonitor.instance;

// 记录性能指标
monitor.recordMetric('page_load_time', 1500.0, unit: 'ms');

// 测量函数执行时间
final result = await monitor.measureFunction('api_call', () async {
  return await apiService.getData();
});
```

### 内存管理

```dart
// 在控制器中正确清理资源
@override
void onClose() {
  // 取消订阅
  subscription?.cancel();
  
  // 清理控制器
  textController.dispose();
  
  super.onClose();
}
```

## 🔧 调试技巧

### 日志调试

```dart
// 使用Logger记录日志
Logger.info('User logged in', tag: 'AUTH');
Logger.error('Login failed', error: e, tag: 'AUTH');

// 用户操作日志
Logger.logUserAction('button_click', data: {
  'button_name': 'login',
  'timestamp': DateTime.now().toIso8601String(),
});
```

### 网络调试

```dart
// 启用网络日志
dio.interceptors.add(LogInterceptor(
  requestBody: true,
  responseBody: true,
  logPrint: (object) => Logger.debug(object.toString()),
));
```

## 📚 最佳实践

### 代码组织

1. **单一职责原则**: 每个类只负责一个功能
2. **依赖注入**: 使用GetX进行依赖管理
3. **响应式编程**: 使用`.obs`创建响应式变量
4. **错误处理**: 统一的错误处理机制

### 性能优化

1. **懒加载**: 使用`Get.lazyPut()`延迟加载
2. **内存管理**: 及时清理不需要的资源
3. **网络优化**: 合理使用缓存和分页
4. **UI优化**: 避免不必要的重建

### 安全考虑

1. **数据加密**: 敏感数据加密存储
2. **令牌管理**: 定期刷新认证令牌
3. **权限控制**: 合理使用应用权限
4. **网络安全**: 使用HTTPS和证书固定

## 🤝 贡献指南

### 代码提交

```bash
# 提交代码前检查
flutter analyze
flutter test

# 提交代码
git add .
git commit -m "feat: add new feature"
git push origin main
```

### 代码审查

1. **代码质量**: 确保代码符合项目规范
2. **测试覆盖**: 新功能需要相应的测试
3. **文档更新**: 更新相关文档
4. **性能影响**: 考虑对性能的影响

## 📞 支持

如果您在使用过程中遇到问题，可以通过以下方式获取帮助：

- 📧 邮箱: support@example.com
- 💬 讨论区: GitHub Discussions
- 🐛 问题反馈: GitHub Issues
- 📖 文档: 项目Wiki

---

**Happy Coding! 🎉**
