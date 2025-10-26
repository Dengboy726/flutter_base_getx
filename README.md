# Base Flutter GetX - 企业级Flutter项目脚手架

这是一个基于GetX的企业级Flutter项目脚手架，提供了完整的项目结构、网络请求、状态管理、错误处理等核心功能。项目采用模块化架构，支持国际化、主题切换、本地存储等企业级特性。

## 🚀 最新更新

- ✅ **EasyLoading集成**: 集成flutter_easyloading，提供统一的加载和错误提示
- ✅ **网络拦截器优化**: 完善了Dio拦截器，支持请求日志、错误处理、Token刷新
- ✅ **全局错误处理**: 统一的错误处理机制，支持网络错误、业务错误分类处理
- ✅ **API服务增强**: 完整的API服务封装，支持文件上传、进度显示
- ✅ **网络诊断工具**: 内置网络连接诊断和测试功能
- ✅ **性能优化**: 遵循Flutter性能优化最佳实践

## 核心功能

### 🚀 状态管理与路由
- **GetX状态管理** - 响应式状态管理、路由管理、依赖注入
- **模块化架构** - 遵循GetX Pattern的完整目录结构
- **底部导航** - 完整的TabBar导航系统，支持页面切换

### 🌐 网络与API
- **Dio网络客户端** - 基于Dio的HTTP客户端，支持拦截器和错误处理
- **请求日志** - 完整的请求和响应日志记录，包含耗时统计
- **错误拦截** - 统一的网络错误处理，支持500、401等状态码拦截
- **Token管理** - 自动Token刷新、过期检测、并发请求处理
- **文件上传** - 支持文件上传和进度显示
- **网络诊断** - 内置网络连接诊断和测试工具

### 🎨 用户体验
- **EasyLoading** - 统一的加载状态和错误提示
- **主题切换** - 支持浅色/深色/跟随系统主题
- **国际化** - 支持中英文切换，JSON文件分离管理
- **响应式设计** - 使用flutter_screenutil适配不同屏幕

### 💾 数据管理
- **本地存储** - 完整的本地存储管理，支持登录持久化
- **日志系统** - 多级别日志管理，支持调试和监控
- **API常量管理** - 统一的API配置和常量管理

### 🛡️ 安全与错误处理
- **全局错误处理** - 完善的错误处理机制和异常管理
- **权限管理** - 完整的应用权限管理功能
- **数据安全** - 敏感数据加密存储和安全验证

## 项目结构

```
lib/
├── app/
│   ├── core/                    # 核心功能
│   │   ├── network/             # 网络请求
│   │   ├── storage/              # 本地存储管理
│   │   └── utils/                # 工具类（日志等）
│   ├── modules/                 # 页面模块
│   │   ├── splash/              # 起始页
│   │   │   ├── bindings/         # 依赖注入
│   │   │   ├── controllers/      # 控制器
│   │   │   ├── providers/        # 数据提供者
│   │   │   └── views/            # 视图
│   │   ├── login/               # 登录页
│   │   ├── register/            # 注册页
│   │   ├── tabbar/              # TabBar页面
│   │   ├── home/                # 首页
│   │   ├── message/             # 消息页面
│   │   ├── profile/             # 我的页面
│   │   └── personal_center/     # 个人中心
│   ├── routes/                  # 路由配置
│   ├── shared/                  # 共享组件和控制器
│   ├── theme/                   # 主题配置
│   └── translations/            # 国际化配置
├── assets/                      # 资源文件
│   ├── images/                  # 图片资源
│   ├── icons/                   # 图标资源
│   ├── languages/               # 语言文件
│   └── fonts/                   # 字体文件
├── main.dart                    # 应用入口
└── ...
```

## 页面结构

每个页面模块都遵循GetX Pattern结构：

```
module_name/
├── bindings/                    # 依赖注入
│   └── module_name_binding.dart
├── controllers/                 # 控制器
│   └── module_name_controller.dart
├── providers/                   # 数据提供者
└── views/                       # 视图
    └── module_name_view.dart
```

## 主要依赖

### 核心框架
- `get: ^4.6.6` - GetX状态管理框架
- `flutter_screenutil: ^5.9.0` - 屏幕适配工具
- `flutter_easyloading: ^3.0.5` - 统一的加载和错误提示

### 网络请求
- `dio: ^5.4.0` - HTTP网络请求库
- `connectivity_plus: ^7.0.0` - 网络连接监控

### 数据存储
- `get_storage: ^2.1.1` - 轻量级本地存储
- `shared_preferences: ^2.2.2` - 偏好设置存储
- `sqflite: ^2.3.0` - SQLite数据库

### 功能扩展
- `permission_handler: ^12.0.1` - 权限管理
- `app_links: ^6.4.1` - 深度链接处理
- `flutter_local_notifications: ^19.5.0` - 本地通知
- `intl: ^0.20.2` - 国际化支持

### 开发工具
- `flutter_lints: ^6.0.0` - 代码质量检查
- `crypto: ^3.0.6` - 加密工具
- `path: ^1.8.3` - 路径处理工具

## 快速开始

### 1. 环境准备

确保您的开发环境已安装：
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Git

### 2. 项目设置

```bash
# 克隆项目
git clone <repository-url>
cd base_flutter_getx

# 安装依赖
flutter pub get

# 清理项目（可选）
flutter clean
flutter pub get
```

### 3. 项目配置

```bash
# 清理项目（可选）
flutter clean
flutter pub get

# 检查代码质量
flutter analyze

# 运行测试
flutter test
```

### 4. 运行项目

```bash
# 调试模式运行
flutter run

# 发布模式构建
flutter build apk --release

# 检查代码质量
flutter analyze

# 运行测试
flutter test
```

### 5. 开发工具

```bash
# 代码格式化
dart format .

# 代码检查
flutter analyze

# 生成代码
flutter packages pub run build_runner build

# 清理生成的文件
flutter packages pub run build_runner clean
```

## 功能说明

### 起始页 (Splash)
- 应用启动页面
- 自动检查登录状态
- 延迟跳转到登录页或首页

### 登录页 (Login)
- 用户名/密码登录
- 记住密码功能
- 表单验证
- 跳转到注册页

### 注册页 (Register)
- 用户注册功能
- 表单验证
- 用户协议确认
- 跳转到登录页

### 首页 (Home)
- 欢迎区域
- 精选推荐
- 分类展示
- 最近浏览
- 底部导航

### 我的页面 (Profile)
- 用户信息展示
- 个人中心入口
- 语言设置
- 主题设置
- 关于我们
- 退出登录

### TabBar页面 (TabBar)
- 底部导航栏管理
- 页面切换控制
- 状态管理
- 页面生命周期管理

### 消息页面 (Message)
- 消息列表展示
- 消息搜索功能
- 消息状态管理（已读/未读）
- 消息操作（删除、标记已读）
- 消息类型分类（系统、活动、安全）

### 个人中心 (Personal Center)
- 编辑个人资料
- 更换头像
- 修改密码
- 隐私设置
- 通知设置
- 安全设置

## 主题配置

项目支持三种主题模式：
- 浅色主题 (Light Theme)
- 深色主题 (Dark Theme)  
- 跟随系统 (System Theme)

## 国际化

支持中英文切换：
- 中文 (zh_CN)
- 英文 (en_US)

## 网络请求系统

### DioClient 网络客户端
基于Dio的HTTP客户端，提供完整的网络请求功能：

#### 核心特性
- **请求日志** - 完整的请求和响应日志，包含耗时统计
- **错误拦截** - 统一的网络错误处理，支持500、401等状态码拦截
- **Token管理** - 自动Token刷新、过期检测、并发请求处理
- **防缓存** - GET请求自动添加时间戳防止缓存
- **网络诊断** - 内置网络连接诊断和测试工具

#### 使用方法
```dart
// 获取DioClient实例
final dioClient = Get.find<DioClient>();

// 基础请求
final response = await dioClient.dio.get('/api/data');

// 网络诊断
await dioClient.diagnoseConnection();
```

### ApiService API服务
提供高级API服务封装：

#### 主要功能
- **通用请求** - GET、POST、PUT、DELETE请求封装
- **文件上传** - 支持文件上传和进度回调
- **请求缓存** - 智能缓存管理和过期处理
- **并发控制** - 防止重复请求和并发管理

#### 使用方法
```dart
// 获取API服务实例
final apiService = Get.find<ApiService>();

// GET请求
final response = await apiService.get<Map<String, dynamic>>('/users');

// POST请求
final response = await apiService.post<Map<String, dynamic>>(
  '/auth/login',
  data: {'username': 'user', 'password': 'pass'},
);

// 文件上传
final response = await apiService.uploadFile(
  '/upload',
  filePath,
  onSendProgress: (sent, total) {
    print('上传进度: ${(sent / total * 100).toInt()}%');
  },
);
```

## 本地存储管理

### StorageManager 类

提供完整的本地存储管理功能：

#### 主要功能
- **认证管理**: 存储用户认证令牌，支持7天有效期
- **用户信息**: 存储用户基本信息（用户名、邮箱、头像等）
- **记住密码**: 支持保存用户名和密码
- **应用设置**: 主题模式、语言设置、首次启动标识
- **数据验证**: 自动检查登录状态有效性

#### 使用方法
```dart
// 获取存储管理器实例
final storage = StorageManager.instance;

// 保存认证令牌
storage.authToken = 'your_token_here';

// 检查登录状态
if (storage.isLoginValid()) {
  // 用户已登录且有效
}

// 保存用户信息
storage.userInfo = {
  'username': 'user123',
  'email': 'user@example.com',
  'avatar': 'avatar_url',
};

// 清除用户数据
storage.clearUserData();
```

## 日志管理系统

### Logger 类

提供统一的日志管理功能：

#### 日志级别
- `debug`: 调试信息
- `info`: 一般信息  
- `warning`: 警告信息
- `error`: 错误信息

#### 使用方法
```dart
// 基本日志
Logger.debug('Debug message');
Logger.info('Info message');
Logger.warning('Warning message');
Logger.error('Error message');

// 带标签的日志
Logger.info('User logged in', tag: 'AUTH');

// 用户操作日志
Logger.logUserAction('login_attempt', data: {
  'username': 'user123',
  'remember_password': true,
});

// 应用状态日志
Logger.logAppState('app_started', data: {
  'version': '1.0.0',
  'platform': 'android',
});

// 网络请求日志
Logger.logRequest('POST', '/api/login', data: {'username': 'user123'});
Logger.logResponse('POST', '/api/login', 200, data: {'token': 'abc123'});
```

## 自动登录功能

### 实现原理
1. **启动检查**: 应用启动时自动检查登录状态
2. **令牌验证**: 验证存储的认证令牌是否有效
3. **时间检查**: 检查登录时间是否在有效期内（7天）
4. **自动跳转**: 根据检查结果自动跳转到相应页面

### 登录持久化
- 用户登录后会自动保存认证信息
- 选择"记住密码"会保存用户名和密码
- 下次启动会自动检查登录状态
- 支持7天自动登录有效期
- 过期后自动清理并跳转到登录页

### 数据安全
- 认证令牌有7天有效期
- 过期数据会自动清理
- 退出登录会清除所有用户相关数据
- 支持完全的数据清理功能

## 安全系统

### SecurityManager 类

提供完整的数据安全保护功能：

#### 主要功能
- **数据加密**: 支持敏感数据的安全加密存储
- **密码强度**: 实时密码强度检测和评分
- **安全令牌**: 生成安全的API密钥和访问令牌
- **数据完整性**: 数据完整性验证和哈希计算

#### 使用方法
```dart
// 获取安全管理器实例
final security = SecurityManager();

// 加密数据
final encrypted = security.encryptData('sensitive_data', 'password');

// 安全存储
await security.secureStore('key', 'data', 'password');

// 安全获取
final data = await security.secureGet('key', 'password');

// 生成安全令牌
final token = security.generateSecureToken();
```

## 错误处理与EasyLoading

### 全局错误处理
项目集成了完善的错误处理机制：

#### 错误类型
- **网络错误** - 连接超时、服务器错误、网络不可用
- **业务错误** - 业务逻辑异常、数据验证错误
- **认证错误** - Token过期、权限不足、登录失效
- **文件上传错误** - 文件过大、格式不支持、上传失败

#### EasyLoading集成
使用flutter_easyloading提供统一的用户体验：

```dart
// 显示加载状态
EasyLoading.show(status: '加载中...');

// 显示成功提示
EasyLoading.showSuccess('操作成功');

// 显示错误提示
EasyLoading.showError('操作失败');

// 显示进度
EasyLoading.showProgress(0.5, status: '上传中... 50%');

// 隐藏加载状态
EasyLoading.dismiss();
```

#### 网络错误自动处理
DioInterceptor会自动拦截和处理网络错误：

```dart
// 500错误 -> "服务器内部错误"
// 401错误 -> "未授权，请重新登录"
// 403错误 -> "禁止访问"
// 404错误 -> "请求的资源不存在"
// 网络超时 -> "连接超时，请检查网络连接"
```

## 性能监控系统

### PerformanceMonitor 类

提供实时性能监控和优化建议：

#### 监控指标
- **响应时间**: 页面加载、API请求、用户交互响应时间
- **内存使用**: 应用内存使用情况和优化建议
- **网络性能**: 网络请求速度和数据传输效率
- **用户行为**: 用户操作路径和性能瓶颈分析

#### 使用方法
```dart
// 获取性能监控器实例
final monitor = PerformanceMonitor.instance;

// 记录性能指标
monitor.recordMetric('page_load_time', 1500.0, unit: 'ms');

// 测量函数执行时间
final result = await monitor.measureFunction('api_call', () async {
  return await apiService.getData();
});

// 获取性能报告
final report = monitor.getPerformanceReport();
```

## 网络监控系统

### NetworkMonitor 类

提供网络状态监控和连接质量检测：

#### 监控功能
- **连接状态**: 实时网络连接状态检测
- **连接类型**: WiFi、移动网络、以太网等连接类型识别
- **网络质量**: 网络延迟、速度、稳定性评估
- **在线状态**: 实际网络可达性检测

#### 使用方法
```dart
// 获取网络监控器实例
final monitor = NetworkMonitor.instance;

// 检查网络状态
if (monitor.isOnlineNow) {
  // 执行网络操作
}

// 获取网络信息
final info = monitor.getNetworkInfo();
```

## 智能缓存系统

### CacheManager 类

提供高效的数据缓存策略和过期管理：

#### 缓存特性
- **自动过期**: 支持设置缓存过期时间
- **智能清理**: 自动清理过期和无效缓存
- **统计信息**: 缓存使用情况和性能统计
- **数据完整性**: 缓存数据完整性验证

#### 使用方法
```dart
// 获取缓存管理器实例
final cache = CacheManager();

// 设置缓存
await cache.setCache('user_data', userData, expirationHours: 24);

// 获取缓存
final data = await cache.getCache<Map<String, dynamic>>('user_data');

// 清理过期缓存
await cache.cleanExpiredCache();
```

## 权限管理系统

### PermissionManager 类

提供完整的应用权限管理功能：

#### 权限类型
- **相机权限**: 拍照和视频录制功能
- **存储权限**: 文件读写和媒体访问
- **位置权限**: GPS定位和位置服务
- **通知权限**: 推送通知和系统通知
- **麦克风权限**: 语音录制和通话功能

#### 使用方法
```dart
// 检查权限
final hasPermission = await PermissionManager.checkCameraPermission();

// 请求权限
final granted = await PermissionManager.requestPermission(Permission.camera);

// 请求多个权限
final results = await PermissionManager.requestPermissions([
  Permission.camera,
  Permission.storage,
  Permission.location,
]);
```

## 底部导航栏 (TabBar)

### TabBarController 类

提供完整的底部导航栏管理功能：

#### 主要功能
- **页面切换**: 支持页面间的平滑切换
- **状态管理**: 管理当前选中的页面索引
- **生命周期**: 页面切换前后的回调处理
- **权限控制**: 可选的页面切换权限检查

#### 使用方法
```dart
// 获取TabBar控制器实例
final controller = Get.find<TabBarController>();

// 切换到底部导航
controller.changeBottomNavIndex(1);

// 直接跳转到指定页面
controller.jumpToPage(2);

// 获取当前页面索引
int currentIndex = controller.currentPageIndex;
```

### 页面结构

底部导航栏包含三个主要页面：

1. **首页 (Home)**
   - 欢迎区域
   - 精选推荐
   - 分类展示
   - 最近浏览

2. **消息页面 (Message)**
   - 消息列表
   - 搜索功能
   - 消息操作
   - 状态管理

3. **我的页面 (Profile)**
   - 用户信息
   - 设置入口
   - 退出登录

### 导航栏特性

- **响应式设计**: 适配不同屏幕尺寸
- **主题适配**: 支持浅色/深色主题
- **动画效果**: 平滑的页面切换动画
- **状态指示**: 清晰的选中状态显示
- **国际化**: 支持多语言切换

### 自定义导航栏

```dart
// 自定义导航项
Widget _buildNavItem(
  BuildContext context, {
  required int index,
  required IconData icon,
  required IconData activeIcon,
  required String label,
}) {
  // 自定义导航项样式
}
```

## 开发规范

1. **架构规范**
   - 遵循GetX Pattern结构
   - 使用响应式设计
   - 模块化开发

2. **数据管理**
   - 使用StorageManager进行本地存储
   - 重要操作都要记录日志
   - 网络请求要有完善的错误处理

3. **用户体验**
   - 统一的错误处理
   - 完整的表单验证
   - 国际化支持
   - 登录状态持久化

4. **日志记录**
   - 用户操作要记录日志
   - 网络请求要记录日志
   - 错误和异常要记录日志
   - 应用状态变化要记录日志

5. **安全考虑**
   - 敏感数据要加密存储
   - 认证令牌要有有效期
   - 退出登录要清除数据
   - 定期清理过期数据

## 故障排除

### 常见问题

1. **网络请求失败**
   ```bash
   # 检查网络连接
   await dioClient.diagnoseConnection();
   
   # 检查API配置
   print('Base URL: ${ApiConstants.getBaseUrl()}');
   ```

2. **500错误不拦截**
   ```bash
   # 检查拦截器顺序
   # 确保DioInterceptor在日志拦截器之前
   # 查看控制台调试日志
   ```

3. **EasyLoading不显示**
   ```bash
   # 检查EasyLoading初始化
   # 确保在main.dart中正确配置
   builder: EasyLoading.init()
   ```

4. **Token刷新失败**
   ```bash
   # 检查refreshToken是否有效
   # 查看网络连接状态
   # 检查API服务器状态
   ```

5. **文件上传失败**
   ```bash
   # 检查文件大小限制
   # 验证文件格式支持
   # 检查网络连接稳定性
   ```

6. **依赖版本冲突**
   ```bash
   # 解决: 更新到最新兼容版本
   flutter pub upgrade
   flutter pub outdated
   ```

### 调试方法

1. **网络诊断**
   ```dart
   // 执行完整的网络诊断
   final dioClient = Get.find<DioClient>();
   await dioClient.diagnoseConnection();
   ```

2. **查看请求日志**
   ```dart
   // 所有网络请求都会自动记录详细日志
   // 包括请求地址、参数、响应数据、耗时等
   ```

3. **检查错误拦截**
   ```dart
   // 查看控制台调试日志
   // DioInterceptor会输出详细的错误处理信息
   ```

4. **测试API连接**
   ```dart
   // 使用公共测试API验证网络功能
   final response = await dioClient.dio.get('https://httpbin.org/status/500');
   ```

## 开发规范

### 架构规范
- **GetX Pattern** - 遵循GetX的模块化架构
- **响应式设计** - 使用Obx和GetBuilder进行状态管理
- **依赖注入** - 使用GetX的依赖注入系统

### 网络请求规范
- **统一错误处理** - 使用DioInterceptor处理所有网络错误
- **请求日志** - 所有请求都会自动记录详细日志
- **Token管理** - 自动处理Token刷新和过期

### 用户体验规范
- **统一加载提示** - 使用EasyLoading显示加载状态
- **错误提示** - 网络错误自动显示用户友好的提示
- **国际化** - 所有用户可见文本都支持多语言

### 代码质量规范
- **日志记录** - 重要操作都要记录日志
- **错误处理** - 完善的异常处理和错误恢复
- **性能优化** - 遵循Flutter性能优化最佳实践

## 许可证

MIT License
