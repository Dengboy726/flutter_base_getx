/// API常量管理
///
/// 集中管理所有API相关的常量配置，包括：
/// - 环境配置（开发、测试、预发布、生产）
/// - 网络请求配置（超时、重试、分页等）
/// - API端点定义
/// - 错误代码定义
/// - 请求/响应字段定义
/// - 缓存配置
/// - 文件上传配置
class ApiConstants {
  /// 私有构造函数，防止实例化
  /// 该类只提供静态常量和静态方法
  ApiConstants._();

  // ==================== 环境配置 ====================

  /// 开发环境标识
  static const String development = 'development';

  /// 预发布环境标识
  static const String staging = 'staging';

  /// 生产环境标识
  static const String production = 'production';

  /// 测试环境标识
  static const String testing = 'testing';

  /// 当前运行环境
  /// 修改此值可以切换不同的API环境
  /// 建议在发布前检查此配置
  static const String currentEnvironment = development;

  /// 根据当前环境获取API基础URL
  ///
  /// 返回对应环境的API服务器地址：
  /// - 开发环境：https://dev-api.baseflutter.com
  /// - 预发布环境：https://staging-api.baseflutter.com
  /// - 生产环境：https://api.baseflutter.com
  /// - 测试环境：https://test-api.baseflutter.com
  ///
  /// @return String API基础URL
  static String getBaseUrl() {
    switch (currentEnvironment) {
      case development:
        return 'http://192.168.1.5:8080/'; // 使用公共测试API
      case staging:
        return 'https://staging-api.baseflutter.com';
      case production:
        return 'https://api.baseflutter.com';
      case testing:
        return 'https://test-api.baseflutter.com';
      default:
        return 'https://api.baseflutter.com';
    }
  }

  // ==================== 基础配置 ====================

  /// API版本号
  /// 用于构建API路径，如：/api/v1
  static const String apiVersion = 'v1';

  /// API路径前缀
  /// 所有API请求都会添加此前缀
  static const String apiPrefix = '/api/$apiVersion';

  /// 完整API基础URL
  /// 包含环境URL和API前缀，如：https://api.baseflutter.com/api/v1
  static String get apiBaseUrl => '${getBaseUrl()}$apiPrefix';

  // ==================== 网络配置 ====================

  /// 连接超时时间
  /// 建立连接的最大等待时间
  static const Duration connectTimeout = Duration(seconds: 30);

  /// 接收超时时间
  /// 接收响应数据的最大等待时间
  static const Duration receiveTimeout = Duration(seconds: 30);

  /// 发送超时时间
  /// 发送请求数据的最大等待时间
  static const Duration sendTimeout = Duration(seconds: 30);

  // ==================== 重试配置 ====================

  /// 最大重试次数
  /// 网络请求失败时的最大重试次数
  static const int maxRetries = 3;

  /// 重试延迟时间
  /// 每次重试之间的等待时间
  static const Duration retryDelay = Duration(seconds: 1);

  // ==================== 分页配置 ====================

  /// 默认分页大小
  /// 每页默认显示的数据条数
  static const int defaultPageSize = 20;

  /// 最大分页大小
  /// 单次请求最多可获取的数据条数
  static const int maxPageSize = 100;

  // ==================== 缓存配置 ====================

  /// 默认缓存时间
  /// 数据在缓存中的默认保存时间
  static const Duration defaultCacheDuration = Duration(hours: 1);

  /// 长期缓存时间
  /// 用于用户信息等相对稳定的数据
  static const Duration longCacheDuration = Duration(days: 7);

  /// 短期缓存时间
  /// 用于实时性要求较高的数据
  static const Duration shortCacheDuration = Duration(minutes: 15);

  // ==================== 认证配置 ====================

  /// 认证令牌请求头名称
  /// 用于在HTTP请求头中传递认证令牌
  static const String authTokenHeader = 'Authorization';

  /// 认证令牌前缀
  /// 与令牌值组合使用，如：Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
  static const String authTokenPrefix = 'Bearer ';

  /// 刷新令牌请求头名称
  /// 用于传递刷新令牌以获取新的访问令牌
  static const String refreshTokenHeader = 'X-Refresh-Token';

  // ==================== 语言配置 ====================

  /// 语言请求头名称
  /// 用于指定客户端支持的语言
  static const String languageHeader = 'Accept-Language';

  /// 默认语言代码
  /// 当客户端未指定语言时使用的默认语言
  static const String defaultLanguage = 'zh-CN';

  // ==================== 设备信息 ====================

  /// 设备ID请求头名称
  /// 用于标识客户端设备
  static const String deviceIdHeader = 'X-Device-ID';

  /// 应用版本请求头名称
  /// 用于传递客户端应用版本信息
  static const String appVersionHeader = 'X-App-Version';

  /// 平台请求头名称
  /// 用于标识客户端运行平台（iOS/Android/Web等）
  static const String platformHeader = 'X-Platform';

  // ==================== API端点 ====================

  // 认证相关端点
  /// 用户登录端点
  static const String login = '/auth/login';

  /// 用户注册端点
  static const String register = '/auth/register';

  /// 用户登出端点
  static const String logout = '/auth/logout';

  /// 刷新令牌端点
  static const String refreshToken = '/auth/refresh';

  /// 忘记密码端点
  static const String forgotPassword = '/auth/forgot-password';

  /// 重置密码端点
  static const String resetPassword = '/auth/reset-password';

  /// 修改密码端点
  static const String changePassword = '/auth/change-password';

  /// 验证邮箱端点
  static const String verifyEmail = '/auth/verify-email';

  /// 重新发送验证邮件端点
  static const String resendVerification = '/auth/resend-verification';

  // 用户相关端点
  /// 获取用户资料端点
  static const String userProfile = '/user/profile';

  /// 更新用户资料端点
  static const String updateProfile = '/user/profile';

  /// 上传用户头像端点
  static const String uploadAvatar = '/user/avatar';

  /// 删除用户账户端点
  static const String deleteAccount = '/user/delete';

  /// 获取用户设置端点
  static const String userSettings = '/user/settings';

  /// 更新用户设置端点
  static const String updateSettings = '/user/settings';

  // 消息相关端点
  /// 获取消息列表端点
  static const String messages = '/messages';

  /// 获取消息详情端点（{id}为消息ID占位符）
  static const String messageDetail = '/messages/{id}';

  /// 标记消息为已读端点
  static const String markAsRead = '/messages/{id}/read';

  /// 删除消息端点
  static const String deleteMessage = '/messages/{id}';

  /// 标记所有消息为已读端点
  static const String markAllRead = '/messages/read-all';

  /// 清空所有消息端点
  static const String clearAllMessages = '/messages/clear-all';

  // 文件上传端点
  /// 通用文件上传端点
  static const String uploadFile = '/upload/file';

  /// 图片上传端点
  static const String uploadImage = '/upload/image';

  /// 视频上传端点
  static const String uploadVideo = '/upload/video';

  /// 文档上传端点
  static const String uploadDocument = '/upload/document';

  // 系统配置端点
  /// 获取应用配置端点
  static const String appConfig = '/config/app';

  /// 获取系统信息端点
  static const String systemInfo = '/config/system';

  /// 检查应用更新端点
  static const String checkUpdate = '/config/update';

  /// 提交用户反馈端点
  static const String feedback = '/config/feedback';

  // 数据分析端点
  /// 数据分析基础端点
  static const String analytics = '/analytics';

  /// 用户行为分析端点
  static const String userBehavior = '/analytics/behavior';

  /// 性能分析端点
  static const String performance = '/analytics/performance';

  /// 错误报告端点
  static const String errorReport = '/analytics/error';

  // ==================== HTTP状态码 ====================

  /// 请求成功
  static const int ok = 200;

  /// 资源创建成功
  static const int created = 201;

  /// 请求成功但无返回内容
  static const int noContent = 204;

  /// 客户端请求错误
  static const int badRequest = 400;

  /// 未授权访问
  static const int unauthorized = 401;

  /// 禁止访问
  static const int forbidden = 403;

  /// 资源未找到
  static const int notFound = 404;

  /// 请求方法不被允许
  static const int methodNotAllowed = 405;

  /// 资源冲突
  static const int conflict = 409;

  /// 请求格式正确但语义错误
  static const int unprocessableEntity = 422;

  /// 请求过于频繁
  static const int tooManyRequests = 429;

  /// 服务器内部错误
  static const int internalServerError = 500;

  /// 网关错误
  static const int badGateway = 502;

  /// 服务不可用
  static const int serviceUnavailable = 503;

  /// 网关超时
  static const int gatewayTimeout = 504;

  // ==================== 错误代码 ====================

  // 网络相关错误
  /// 网络连接错误
  static const String networkError = 'NETWORK_ERROR';

  /// 请求超时错误
  static const String timeoutError = 'TIMEOUT_ERROR';

  /// 连接建立失败错误
  static const String connectionError = 'CONNECTION_ERROR';

  // 认证相关错误
  /// 认证令牌已过期
  static const String authTokenExpired = 'AUTH_TOKEN_EXPIRED';

  /// 认证令牌无效
  static const String authTokenInvalid = 'AUTH_TOKEN_INVALID';

  /// 权限不足
  static const String authPermissionDenied = 'AUTH_PERMISSION_DENIED';

  /// 账户被锁定
  static const String authAccountLocked = 'AUTH_ACCOUNT_LOCKED';

  /// 账户被禁用
  static const String authAccountDisabled = 'AUTH_ACCOUNT_DISABLED';

  // 业务逻辑错误
  /// 数据验证错误
  static const String validationError = 'VALIDATION_ERROR';

  /// 业务逻辑错误
  static const String businessLogicError = 'BUSINESS_LOGIC_ERROR';

  /// 资源未找到
  static const String resourceNotFound = 'RESOURCE_NOT_FOUND';

  /// 资源冲突
  static const String resourceConflict = 'RESOURCE_CONFLICT';

  /// 请求频率超限
  static const String rateLimitExceeded = 'RATE_LIMIT_EXCEEDED';

  // 服务器错误
  /// 服务器内部错误
  static const String serverError = 'SERVER_ERROR';

  /// 数据库错误
  static const String databaseError = 'DATABASE_ERROR';

  /// 外部服务错误
  static const String externalServiceError = 'EXTERNAL_SERVICE_ERROR';

  /// 系统维护模式
  static const String maintenanceMode = 'MAINTENANCE_MODE';

  // ==================== 请求参数 ====================

  /// 分页页码参数名
  static const String page = 'page';

  /// 分页大小参数名
  static const String pageSize = 'page_size';

  /// 排序字段参数名
  static const String sortBy = 'sort_by';

  /// 排序顺序参数名（asc/desc）
  static const String sortOrder = 'sort_order';

  /// 搜索关键词参数名
  static const String search = 'search';

  /// 关键词参数名
  static const String keyword = 'keyword';

  /// 分类参数名
  static const String category = 'category';

  /// 状态参数名
  static const String status = 'status';

  /// 开始日期参数名
  static const String startDate = 'start_date';

  /// 结束日期参数名
  static const String endDate = 'end_date';

  /// 时区参数名
  static const String timezone = 'timezone';

  /// 过滤条件参数名
  static const String filter = 'filter';

  /// 包含字段参数名
  static const String include = 'include';

  /// 排除字段参数名
  static const String exclude = 'exclude';

  // ==================== 响应字段 ====================

  /// 响应数据字段名
  static const String data = 'data';

  /// 响应消息字段名
  static const String message = 'message';

  /// 响应代码字段名
  static const String code = 'code';

  /// 请求成功标识字段名
  static const String success = 'success';

  /// 时间戳字段名
  static const String timestamp = 'timestamp';

  /// 请求ID字段名
  static const String requestId = 'request_id';

  /// 分页信息字段名
  static const String pagination = 'pagination';

  /// 元数据字段名
  static const String meta = 'meta';

  // ==================== 分页字段 ====================

  /// 当前页码字段名
  static const String currentPage = 'current_page';

  /// 总页数字段名
  static const String totalPages = 'total_pages';

  /// 总数据条数字段名
  static const String totalItems = 'total_items';

  /// 是否有下一页字段名
  static const String hasNext = 'has_next';

  /// 是否有上一页字段名
  static const String hasPrev = 'has_prev';

  /// 下一页URL字段名
  static const String nextPage = 'next_page';

  /// 上一页URL字段名
  static const String prevPage = 'prev_page';

  // ==================== 缓存键 ====================

  /// 用户资料缓存键
  static const String userProfileCache = 'user_profile';

  /// 应用配置缓存键
  static const String appConfigCache = 'app_config';

  /// 系统信息缓存键
  static const String systemInfoCache = 'system_info';

  /// 消息列表缓存键
  static const String messagesCache = 'messages';

  /// 通知缓存键
  static const String notifications = 'notifications';

  /// 设置缓存键
  static const String settings = 'settings';

  /// 权限缓存键
  static const String permissions = 'permissions';

  // ==================== 文件类型 ====================

  /// 图片文件类型
  static const String image = 'image';

  /// 视频文件类型
  static const String video = 'video';

  /// 音频文件类型
  static const String audio = 'audio';

  /// 文档文件类型
  static const String document = 'document';

  /// 压缩包文件类型
  static const String archive = 'archive';

  /// 其他文件类型
  static const String other = 'other';

  // ==================== 文件扩展名 ====================

  /// 支持的图片文件扩展名
  static const List<String> imageExtensions = [
    '.jpg',
    '.jpeg',
    '.png',
    '.gif',
    '.bmp',
    '.webp',
    '.svg',
  ];

  /// 支持的视频文件扩展名
  static const List<String> videoExtensions = [
    '.mp4',
    '.avi',
    '.mov',
    '.wmv',
    '.flv',
    '.webm',
    '.mkv',
  ];

  /// 支持的音频文件扩展名
  static const List<String> audioExtensions = [
    '.mp3',
    '.wav',
    '.flac',
    '.aac',
    '.ogg',
    '.m4a',
  ];

  /// 支持的文档文件扩展名
  static const List<String> documentExtensions = [
    '.pdf',
    '.doc',
    '.docx',
    '.xls',
    '.xlsx',
    '.ppt',
    '.pptx',
    '.txt',
  ];

  /// 支持的压缩包文件扩展名
  static const List<String> archiveExtensions = [
    '.zip',
    '.rar',
    '.7z',
    '.tar',
    '.gz',
  ];

  // ==================== 文件大小限制 ====================

  /// 图片文件最大大小（10MB）
  static const int imageMaxSize = 10 * 1024 * 1024;

  /// 视频文件最大大小（100MB）
  static const int videoMaxSize = 100 * 1024 * 1024;

  /// 音频文件最大大小（50MB）
  static const int audioMaxSize = 50 * 1024 * 1024;

  /// 文档文件最大大小（20MB）
  static const int documentMaxSize = 20 * 1024 * 1024;

  /// 压缩包文件最大大小（50MB）
  static const int archiveMaxSize = 50 * 1024 * 1024;

  // ==================== 工具方法 ====================

  /// 获取完整API URL
  ///
  /// 根据当前环境和API端点构建完整的API URL
  ///
  /// @param endpoint API端点，如：'/auth/login'
  /// @return String 完整的API URL，如：'https://api.baseflutter.com/api/v1/auth/login'
  //
  static String getApiUrl(String endpoint) =>
      '${getBaseUrl()}$apiPrefix$endpoint';

  /// 获取文件上传URL
  ///
  /// 根据文件类型构建文件上传的API URL
  ///
  /// @param type 文件类型，如：'image', 'video', 'document'
  /// @return String 文件上传URL，如：'https://api.baseflutter.com/api/v1/upload/image'
  static String getUploadUrl(String type) =>
      '${getBaseUrl()}$apiPrefix/upload/$type';

  /// 获取WebSocket连接URL
  ///
  /// 将HTTP URL转换为WebSocket URL
  ///
  /// @return String WebSocket URL，如：'wss://api.baseflutter.com/api/v1/ws'
  static String getWebSocketUrl() {
    final baseUrl = getBaseUrl().replaceFirst('https://', 'wss://');
    return '$baseUrl$apiPrefix/ws';
  }
}
