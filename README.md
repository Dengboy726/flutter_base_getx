# Base Flutter GetX - 企业级Flutter项目脚手架

这是一个基于GetX的企业级Flutter项目脚手架，包含了完整的项目结构、常用功能和最佳实践。项目已经过全面优化，确保代码质量和可维护性。

## 🚀 最新更新

- ✅ **依赖更新**: 所有依赖已更新到最新兼容版本
- ✅ **Firebase移除**: 移除了Firebase依赖，简化项目配置
- ✅ **Android构建**: 修复了所有Android构建问题
- ✅ **代码清理**: 删除了未使用的代码和依赖
- ✅ **项目结构**: 完整的providers和models目录结构
- ✅ **API兼容性**: 修复了所有API变更导致的错误

## 功能特性

- 🚀 **GetX状态管理** - 使用GetX进行状态管理、路由管理和依赖注入
- 🌐 **国际化支持** - 支持中英文切换，JSON文件分离管理
- 🎨 **主题切换** - 支持浅色/深色/跟随系统主题
- 🌍 **网络请求** - 基于Dio的HTTP客户端，包含拦截器和错误处理
- 📱 **响应式设计** - 使用flutter_screenutil适配不同屏幕
- 🏗️ **模块化架构** - 遵循GetX Pattern的目录结构
- 💾 **本地存储** - 完整的本地存储管理，支持登录持久化
- 📝 **日志系统** - 多级别日志管理，支持调试和监控
- 📱 **底部导航** - 完整的TabBar导航系统，支持页面切换
- 🛡️ **安全** - 数据加密、权限管理、安全存储
- 🔧 **错误处理** - 完善的错误处理机制和异常管理
- 📊 **性能监控** - 实时性能监控和优化建议
- 🌐 **网络监控** - 网络状态监控和连接质量检测
- 💾 **智能缓存** - 高效的数据缓存策略和过期管理
- 🗄️ **数据库ORM** - 完整的SQLite数据库支持和ORM
- 🔔 **推送通知** - Firebase推送通知和本地通知
- 🔗 **深度链接** - 完整的深度链接处理和导航
- 🧪 **单元测试** - 完整的测试框架和测试用例
- 🚀 **CI/CD** - 自动化构建、测试和部署
- 📊 **代码质量** - 代码质量检查和规范
- 🔧 **API常量管理** - 统一的API配置和常量管理
- 🌐 **网络服务层** - 完整的API服务封装和错误处理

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
- `cupertino_icons: ^1.0.8` - iOS风格图标

### 网络和存储
- `dio: ^5.4.0` - HTTP网络请求库
- `get_storage: ^2.1.1` - 轻量级本地存储
- `shared_preferences: ^2.2.2` - 偏好设置存储
- `connectivity_plus: ^7.0.0` - 网络连接监控

### 通知服务
- `flutter_local_notifications: ^19.5.0` - 本地通知
- ~~`firebase_core: ^4.2.0`~~ - Firebase核心服务 (已移除)
- ~~`firebase_messaging: ^16.0.3`~~ - Firebase推送通知 (已移除)

### 权限和工具
- `permission_handler: ^12.0.1` - 权限管理
- `app_links: ^6.4.1` - 深度链接处理
- `sqflite: ^2.3.0` - SQLite数据库
- `path: ^1.8.3` - 路径处理工具

### 开发工具
- `flutter_lints: ^6.0.0` - 代码质量检查
- `mockito: ^5.4.2` - 单元测试模拟
- `build_runner: ^2.4.7` - 代码生成工具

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

## 网络请求

基于Dio的HTTP客户端，包含：
- 请求/响应拦截器
- 错误处理
- 认证token自动添加
- 语言标识自动添加
- 完整的日志记录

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

## 错误处理

### ErrorHandler 类

提供完善的错误处理和异常管理：

#### 错误类型
- **网络错误**: 网络连接、超时、服务器错误
- **业务错误**: 业务逻辑异常和数据处理错误
- **认证错误**: 登录过期、权限不足、令牌无效
- **未知错误**: 未分类的异常和系统错误

#### 使用方法
```dart
// 全局错误处理
ErrorHandler.handleError(exception, stackTrace, context: 'API_CALL');

// 显示网络错误
ErrorHandler.showNetworkError();

// 显示业务错误
ErrorHandler.showBusinessError('操作失败');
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

1. **Firebase已移除**
   ```bash
   # Firebase依赖已完全移除
   # 项目不再依赖Firebase服务
   # 使用本地通知替代推送通知
   ```

2. **Android构建失败**
   ```bash
   # 错误: core library desugaring required
   # 解决: 已在android/app/build.gradle中配置
   coreLibraryDesugaringEnabled true
   dependencies {
     coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.1.4'
   }
   ```

3. **依赖版本冲突**
   ```bash
   # 解决: 更新到最新兼容版本
   flutter pub upgrade
   flutter pub outdated
   ```

4. **登录状态丢失**
   - 检查令牌是否过期（7天有效期）
   - 查看日志中的认证信息
   - 验证网络连接状态

5. **数据不持久**
   - 检查存储权限
   - 验证StorageManager初始化
   - 查看存储状态信息

6. **日志不显示**
   - 检查日志级别设置
   - 确认调试模式开启
   - 查看控制台输出

7. **自动登录失败**
   - 检查网络连接
   - 验证令牌有效性
   - 查看登录时间是否过期

### 调试方法

1. **查看存储状态**
   ```dart
   final info = StorageManager.instance.getStorageInfo();
   print('Storage Info: $info');
   ```

2. **查看日志输出**
   - 在调试模式下查看控制台
   - 使用Logger记录关键操作
   - 检查网络请求日志

3. **测试登录流程**
   - 验证登录API调用
   - 检查令牌保存
   - 测试自动登录逻辑

## 数据库ORM系统

### DatabaseHelper 类

提供完整的SQLite数据库支持：

#### 主要功能
- **数据库管理**: 自动创建、升级、初始化数据库
- **表结构**: 用户、消息、缓存、日志、性能指标表
- **事务支持**: 完整的事务处理机制
- **数据清理**: 自动清理过期数据

#### 使用方法
```dart
// 获取数据库实例
final db = DatabaseHelper();

// 执行事务
await db.transaction((txn) async {
  await txn.insert('users', userData);
  await txn.insert('messages', messageData);
});

// 获取数据库统计
final stats = await db.getDatabaseStats();
```

## 推送通知系统

### NotificationService 类

提供完整的推送通知功能：

#### 主要功能
- **Firebase集成**: 完整的FCM推送通知支持
- **本地通知**: 应用内通知和提醒
- **权限管理**: 通知权限请求和管理
- **主题订阅**: 支持主题订阅和取消订阅

#### 使用方法
```dart
// 获取通知服务实例
final notification = NotificationService.instance;

// 发送本地通知
await notification.sendLocalNotification(
  title: '新消息',
  body: '您有一条新消息',
);

// 订阅主题
await notification.subscribeToTopic('news');
```

## 深度链接系统

### DeeplinkService 类

提供完整的深度链接处理：

#### 主要功能
- **链接解析**: 自动解析深度链接参数
- **页面导航**: 根据链接自动导航到相应页面
- **参数处理**: 支持复杂的链接参数传递
- **历史记录**: 链接访问历史记录

#### 使用方法
```dart
// 获取深度链接服务实例
final deeplink = DeeplinkService.instance;

// 生成深度链接
final link = deeplink.generateDeeplink(
  path: '/profile',
  params: {'user_id': '123'},
);

// 生成分享链接
final shareLink = deeplink.generateShareLink(
  path: '/home',
  params: {'tab': 'news'},
);
```

## 单元测试系统

### 测试框架

完整的单元测试支持：

#### 测试覆盖
- **存储管理测试**: StorageManager功能测试
- **错误处理测试**: ErrorHandler异常处理测试
- **安全功能测试**: SecurityManager加密功能测试
- **性能监控测试**: PerformanceMonitor指标测试

#### 运行测试
```bash
# 运行所有测试
flutter test

# 运行特定测试
flutter test test/unit/storage_manager_test.dart

# 生成测试覆盖率报告
flutter test --coverage
```

## CI/CD 自动化

### GitHub Actions

完整的自动化流程：

#### 持续集成
- **代码检查**: 自动代码格式化和lint检查
- **单元测试**: 自动运行测试并生成覆盖率报告
- **安全扫描**: 自动安全漏洞扫描
- **构建验证**: 多平台构建验证

#### 持续部署
- **自动发布**: 标签触发自动发布流程
- **应用商店**: 自动上传到Google Play和App Store
- **版本管理**: 自动版本号管理和发布说明

## 代码质量保证

### 质量检查工具

完整的代码质量保证：

#### 静态分析
- **代码规范**: 严格的代码风格检查
- **类型安全**: 强类型检查和空安全
- **性能分析**: 代码性能问题检测
- **安全扫描**: 安全漏洞和风险检测

#### 质量指标
- **代码覆盖率**: 测试覆盖率统计
- **复杂度分析**: 代码复杂度评估
- **重复代码**: 重复代码检测
- **依赖分析**: 依赖关系分析

## API常量管理系统

### ApiConstants 类

提供统一的API配置和常量管理：

#### 主要功能
- **环境配置**: 支持开发、测试、预发布、生产环境
- **API端点**: 统一的API端点管理
- **状态码**: HTTP状态码常量
- **错误代码**: 业务错误代码定义
- **请求参数**: 统一的请求参数名称
- **响应字段**: 统一的响应字段名称
- **缓存配置**: 缓存键和过期时间管理
- **文件配置**: 文件类型和大小限制

#### 使用方法
```dart
// 获取API基础URL
final baseUrl = ApiConstants.getBaseUrl();

// 获取完整API URL
final loginUrl = ApiConstants.getApiUrl(ApiConstants.Endpoints.login);

// 使用状态码
if (response.statusCode == ApiConstants.StatusCodes.unauthorized) {
  // 处理未授权
}

// 使用错误代码
if (error.code == ApiConstants.ErrorCodes.authTokenExpired) {
  // 处理令牌过期
}
```

## 网络服务层

### ApiService 类

提供完整的API服务封装：

#### 主要功能
- **通用请求**: GET、POST、PUT、DELETE请求封装
- **文件上传**: 支持文件上传和进度回调
- **分页请求**: 统一的分页数据处理
- **响应处理**: 统一的响应数据解析
- **错误处理**: 分类错误处理和用户友好提示

#### 使用方法
```dart
// 获取API服务实例
final apiService = ApiService.instance;

// GET请求
final response = await apiService.get<Map<String, dynamic>>('/users');

// POST请求
final response = await apiService.post<Map<String, dynamic>>(
  '/auth/login',
  data: {'username': 'user', 'password': 'pass'},
);

// 分页请求
final response = await apiService.getPaginated<Map<String, dynamic>>(
  '/messages',
  page: 1,
  pageSize: 20,
);
```

### AuthApiService 类

提供认证相关的API服务：

#### 主要功能
- **用户登录**: 完整的登录流程
- **用户注册**: 用户注册和验证
- **密码管理**: 忘记密码、重置密码、修改密码
- **令牌管理**: 刷新令牌、验证令牌
- **邮箱验证**: 邮箱验证和重新发送验证邮件

#### 使用方法
```dart
// 获取认证API服务实例
final authService = AuthApiService.instance;

// 用户登录
final response = await authService.login(
  username: 'username',
  password: 'password',
  rememberMe: true,
);

// 用户注册
final response = await authService.register(
  username: 'username',
  email: 'email@example.com',
  password: 'password',
);

// 忘记密码
final response = await authService.forgotPassword(
  email: 'email@example.com',
);
```

## 许可证

MIT License
