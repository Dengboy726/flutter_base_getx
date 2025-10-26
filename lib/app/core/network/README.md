# 企业级网络请求模块

这是一个完整的、企业级的 Flutter 网络请求模块，基于 Dio 和 GetX 构建。

## 🚀 主要特性

### ✅ 企业级功能
- **自动 Token 刷新** - 无缝处理认证过期
- **请求缓存** - 智能缓存机制，减少重复请求
- **请求去重** - 避免并发重复请求
- **网络状态监控** - 实时监控网络连接状态
- **错误处理** - 统一的错误处理和用户提示
- **请求重试** - 自动重试失败的请求
- **文件上传下载** - 支持单文件和批量文件操作
- **进度回调** - 实时上传下载进度
- **拦截器系统** - 灵活的请求/响应拦截

### 🔧 技术特性
- **类型安全** - 完整的类型定义
- **内存管理** - 自动清理和资源管理
- **性能优化** - 高效的缓存和请求管理
- **日志系统** - 完整的请求日志记录
- **配置灵活** - 运行时配置更新

## 📦 模块结构

```
lib/app/core/network/
├── api_service.dart          # API 服务基类
├── dio_client.dart          # Dio 客户端配置
├── dio_interceptor.dart     # 响应拦截器
├── network_binding.dart     # 服务绑定
├── network_monitor.dart     # 网络状态监控
└── README.md               # 使用文档
```

## 🛠️ 快速开始

### 1. 初始化网络服务

在 `main.dart` 中初始化：

```dart
import 'package:get/get.dart';
import 'app/core/network/network_binding.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: NetworkBinding(), // 初始化网络服务
      home: HomePage(),
    );
  }
}
```

### 2. 基础 API 请求

```dart
// 获取 API 服务实例
final apiService = Get.find<ApiService>();

// GET 请求（默认不缓存，使用泛型）
final Map<String, dynamic> userData = await apiService.get<Map<String, dynamic>>(
  '/user/profile',
  (data) => data as Map<String, dynamic>,
);

// GET 请求（显式启用缓存）
final Map<String, dynamic> cachedData = await apiService.get<Map<String, dynamic>>(
  '/user/profile',
  (data) => data as Map<String, dynamic>,
  queryParameters: {'id': '123'},
  useCache: true, // 显式启用缓存
  cacheDuration: 300, // 5分钟缓存
);

// POST 请求
final result = await apiService.post(
  '/user/update',
  queryParameters: {'version': 'v1'}, // 查询参数
  data: {'name': '新用户名'}, // 请求体数据
);

// 文件上传
await apiService.uploadFile(
  '/upload/avatar',
  '/path/to/avatar.jpg',
  onSendProgress: (sent, total) {
    print('上传进度: ${(sent / total * 100).toStringAsFixed(1)}%');
  },
);
```

### 3. 认证 API 使用

```dart
final authApi = Get.find<AuthApiService>();

// 用户登录
final loginResult = await authApi.login({
  'username': 'user@example.com',
  'password': 'password123',
});

// 刷新 Token（自动调用）
// 系统会自动处理 Token 过期和刷新
```

### 4. 网络状态监控

```dart
final networkMonitor = Get.find<NetworkMonitor>();

// 监听网络状态变化
ever(networkMonitor.isConnected, (bool isConnected) {
  print('网络连接状态: $isConnected');
});

// 获取网络信息
final networkInfo = networkMonitor.getNetworkInfo();
print('网络信息: $networkInfo');
```

### 5. 缓存管理

```dart
final apiService = Get.find<ApiService>();

// 获取缓存统计
final cacheStats = apiService.getCacheStats();

// 清除特定路径的缓存
apiService.clearCacheForPath('/user/profile');

// 清除所有缓存
apiService.clearCache();
```

### 6. 错误处理和重试

```dart
try {
  // 带重试的请求
  final result = await apiService.requestWithRetry(
    () => apiService.get('/api/unstable-endpoint'),
    maxRetries: 3,
    retryDelay: const Duration(seconds: 2),
  );
} catch (e) {
  print('请求失败: $e');
}
```

## 🔧 高级配置

### 动态配置

```dart
final dioClient = Get.find<DioClient>();

// 更新基础 URL
dioClient.updateBaseUrl('https://api.production.com');

// 更新超时配置
dioClient.updateTimeouts(
  connectTimeout: const Duration(seconds: 15),
  receiveTimeout: const Duration(seconds: 30),
);

// 添加自定义请求头
dioClient.addHeaders({
  'X-App-Version': '1.0.0',
  'X-Platform': 'Flutter',
});
```

### 自定义拦截器

```dart
final apiService = Get.find<ApiService>();

// 添加请求拦截器
apiService.addRequestInterceptor((options, handler) {
  print('请求: ${options.method} ${options.path}');
  handler.next(options);
});

// 添加响应拦截器
apiService.addResponseInterceptor((response, handler) {
  print('响应: ${response.statusCode}');
  handler.next(response);
});
```

## 🎯 泛型类型安全

### 使用自定义模型类

```dart
// 定义用户模型
class User {
  final String id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }
}

// 使用泛型获取用户数据
final User user = await apiService.get<User>(
  '/user/profile',
  (data) => User.fromJson(data as Map<String, dynamic>),
);

// 获取用户列表
final List<User> users = await apiService.get<List<User>>(
  '/users',
  (data) => (data as List).map((item) => User.fromJson(item as Map<String, dynamic>)).toList(),
);
```

### API 响应包装类

```dart
class ApiResponse<T> {
  final int code;
  final String message;
  final T? data;

  ApiResponse({required this.code, required this.message, this.data});

  factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT) {
    return ApiResponse<T>(
      code: json['code'] as int,
      message: json['message'] as String,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }
}

// 使用包装的 API 响应
final ApiResponse<User> response = await apiService.get<ApiResponse<User>>(
  '/user/123',
  (data) => ApiResponse.fromJson(data as Map<String, dynamic>, (userData) => User.fromJson(userData as Map<String, dynamic>)),
);
```

## 📋 API 参考

### ApiService 主要方法

- `get<T>(path, fromJson, {queryParameters, useCache, cacheDuration, forceRefresh, options})` - GET 请求（默认不缓存）
- `post(path, {data, queryParameters, options})` - POST 请求
- `put(path, {data, queryParameters, options})` - PUT 请求
- `delete(path, {data, queryParameters, options})` - DELETE 请求
- `uploadFile(path, filePath, {data, onSendProgress, options})` - 文件上传
- `uploadMultipleFiles(path, filePaths, {data, onSendProgress, options})` - 批量文件上传
- `downloadFile(path, savePath, {onReceiveProgress})` - 文件下载
- `requestWithRetry(request, {maxRetries, retryDelay})` - 带重试的请求
- `clearCache()` - 清空所有缓存
- `clearCacheForPath(path)` - 清空指定路径的缓存
- `getCacheStats()` - 获取缓存统计信息

### NetworkMonitor 主要属性

- `isConnected` - 网络连接状态
- `connectionType` - 连接类型 (wifi/mobile/ethernet)
- `isOnline` - 在线状态
- `networkSpeed` - 网络速度
- `latency` - 网络延迟

## ⚠️ 注意事项

1. **类型安全**: 使用泛型 `Future<T>` 和 `fromJson` 函数确保类型安全
2. **缓存策略**: GET 请求默认不缓存，需要显式启用
3. **Token 管理**: Token 会自动刷新，无需手动处理
4. **错误处理**: 所有网络错误都会被统一处理
5. **内存管理**: 缓存会自动清理，避免内存泄漏
6. **网络监控**: 建议在应用启动时初始化网络监控
7. **文件操作**: 文件上传下载支持进度回调
8. **请求去重**: 相同请求会自动去重，避免重复网络调用
9. **泛型使用**: 建议为所有 API 调用指定具体的返回类型
10. **模型类**: 建议为 API 响应创建对应的模型类

## 🔍 故障排除

### 常见问题

1. **Token 刷新失败**: 检查 refresh token 是否有效
2. **缓存不生效**: 确认 `useCache` 参数显式设置为 true
3. **网络状态不准确**: 确保网络监控服务已正确初始化
4. **文件上传失败**: 检查文件路径和权限

### 调试技巧

```dart
// 启用详细日志
Logger.setLevel(LogLevel.debug);

// 查看缓存状态
final stats = apiService.getCacheStats();
print('缓存统计: $stats');

// 检查网络状态
final networkInfo = networkMonitor.getNetworkInfo();
print('网络信息: $networkInfo');
```

## 📈 性能优化建议

1. **合理使用缓存**: 为频繁请求的数据显式启用缓存
2. **批量操作**: 使用批量上传减少请求次数
3. **请求去重**: 避免同时发起相同的请求
4. **网络监控**: 根据网络状态调整请求策略
5. **错误重试**: 为不稳定的接口启用重试机制

---

这个网络模块已经过企业级测试，可以直接在生产环境中使用。如有问题，请检查日志输出或联系开发团队。