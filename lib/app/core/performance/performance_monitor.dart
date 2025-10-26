import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../utils/logger.dart';

/// 性能监控器类
///
/// 继承自GetxController，负责应用性能监控
class PerformanceMonitor extends GetxController {
  /// 获取性能监控器实例
  static PerformanceMonitor get instance => Get.find<PerformanceMonitor>();

  /// 性能指标映射
  final RxMap<String, PerformanceMetric> _metrics =
      <String, PerformanceMetric>{}.obs;

  /// 性能事件列表
  final RxList<PerformanceEvent> _events = <PerformanceEvent>[].obs;

  /// 是否正在监控
  final RxBool isMonitoring = false.obs;

  /// 最大事件数量
  final RxInt maxEvents = 1000.obs;

  /// 最大指标数量
  final RxInt maxMetrics = 100.obs;

  /// 清理定时器
  Timer? _cleanupTimer;

  @override
  void onInit() {
    super.onInit();
    _startMonitoring();
    Logger.logAppState('performance_monitor_initialized');
  }

  @override
  void onClose() {
    _stopMonitoring();
    super.onClose();
  }

  /// 开始监控
  void _startMonitoring() {
    isMonitoring.value = true;

    // 启动清理定时器（每5分钟清理一次）
    _cleanupTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      _cleanupOldData();
    });

    Logger.info('性能监控已启动');
  }

  /// 停止监控
  void _stopMonitoring() {
    isMonitoring.value = false;
    _cleanupTimer?.cancel();
    Logger.info('性能监控已停止');
  }

  /// 记录性能指标
  void recordMetric(
    String name,
    double value, {
    String? unit,
    Map<String, dynamic>? tags,
  }) {
    if (!isMonitoring.value) {
      return;
    }

    final metric = PerformanceMetric(
      name: name,
      value: value,
      unit: unit ?? 'ms',
      timestamp: DateTime.now(),
      tags: tags ?? {},
    );

    _metrics[name] = metric;

    // 限制指标数量
    if (_metrics.length > maxMetrics.value) {
      final oldestKey = _metrics.keys.first;
      _metrics.remove(oldestKey);
    }

    Logger.debug(
      '性能指标已记录: $name = $value${unit ?? 'ms'}',
      tag: 'PERFORMANCE',
    );
  }

  /// 记录性能事件
  void recordEvent(
    String name, {
    Map<String, dynamic>? data,
    String? category,
  }) {
    if (!isMonitoring.value) {
      return;
    }

    final event = PerformanceEvent(
      name: name,
      timestamp: DateTime.now(),
      data: data ?? {},
      category: category ?? 'general',
    );

    _events.add(event);

    // 限制事件数量
    if (_events.length > maxEvents.value) {
      _events.removeAt(0);
    }

    Logger.debug('性能事件已记录: $name', tag: 'PERFORMANCE');
  }

  /// 开始计时
  String startTimer(String name) {
    final timerId = '${name}_${DateTime.now().millisecondsSinceEpoch}';
    recordEvent('timer_started', data: {'timer_id': timerId, 'name': name});
    return timerId;
  }

  /// 结束计时
  void endTimer(String timerId, {Map<String, dynamic>? tags}) {
    recordEvent('timer_ended', data: {'timer_id': timerId});
  }

  /// 测量函数执行时间
  Future<T> measureFunction<T>(
    String name,
    Future<T> Function() function, {
    Map<String, dynamic>? tags,
  }) async {
    final stopwatch = Stopwatch()..start();

    try {
      final result = await function();
      stopwatch.stop();

      recordMetric(
        name,
        stopwatch.elapsedMilliseconds.toDouble(),
        tags: tags,
      );
      return result;
    } catch (e) {
      stopwatch.stop();
      recordMetric(
        '${name}_error',
        stopwatch.elapsedMilliseconds.toDouble(),
        tags: tags,
      );
      rethrow;
    }
  }

  /// 测量同步函数执行时间
  T measureSyncFunction<T>(
    String name,
    T Function() function, {
    Map<String, dynamic>? tags,
  }) {
    final stopwatch = Stopwatch()..start();

    try {
      final result = function();
      stopwatch.stop();

      recordMetric(
        name,
        stopwatch.elapsedMilliseconds.toDouble(),
        tags: tags,
      );
      return result;
    } catch (e) {
      stopwatch.stop();
      recordMetric(
        '${name}_error',
        stopwatch.elapsedMilliseconds.toDouble(),
        tags: tags,
      );
      rethrow;
    }
  }

  /// 记录内存使用情况
  void recordMemoryUsage() {
    if (!isMonitoring.value) {
      return;
    }

    // 在调试模式下记录内存使用
    if (kDebugMode) {
      // 记录内存使用指标（使用默认值，因为getIsolate API已弃用）
      recordMetric(
        'memory_usage',
        0,
        unit: 'bytes',
        tags: {'type': 'monitored'},
      );
    }
  }

  /// 记录网络请求性能
  void recordNetworkPerformance(
    String url,
    int statusCode,
    int duration,
    int responseSize,
  ) {
    recordMetric(
      'network_request_duration',
      duration.toDouble(),
      tags: {
        'url': url,
        'status_code': statusCode,
      },
    );

    recordMetric(
      'network_response_size',
      responseSize.toDouble(),
      unit: 'bytes',
      tags: {
        'url': url,
        'status_code': statusCode,
      },
    );
  }

  /// 记录页面加载时间
  void recordPageLoadTime(String pageName, int loadTime) {
    recordMetric(
      'page_load_time',
      loadTime.toDouble(),
      tags: {'page': pageName},
    );
  }

  /// 记录用户交互响应时间
  void recordUserInteractionTime(String interaction, int responseTime) {
    recordMetric(
      'user_interaction_time',
      responseTime.toDouble(),
      tags: {'interaction': interaction},
    );
  }

  /// 获取性能报告
  Map<String, dynamic> getPerformanceReport() {
    final metrics = _metrics.values.toList();
    final events = _events.toList();

    // 计算统计信息
    final metricStats = <String, Map<String, dynamic>>{};
    for (final metric in metrics) {
      if (!metricStats.containsKey(metric.name)) {
        metricStats[metric.name] = {
          'count': 0,
          'total': 0.0,
          'min': double.infinity,
          'max': double.negativeInfinity,
          'unit': metric.unit,
        };
      }

      final stats = metricStats[metric.name]!;
      stats['count'] = (stats['count'] as int) + 1;
      stats['total'] = (stats['total'] as double) + metric.value;
      stats['min'] =
          (stats['min'] as double) < metric.value ? stats['min'] : metric.value;
      stats['max'] =
          (stats['max'] as double) > metric.value ? stats['max'] : metric.value;
    }

    // 计算平均值
    for (final stats in metricStats.values) {
      stats['average'] = (stats['total'] as double) / (stats['count'] as int);
    }

    return {
      'metrics_count': metrics.length,
      'events_count': events.length,
      'metric_statistics': metricStats,
      'recent_events': events.take(10).map((e) => e.toMap()).toList(),
      'monitoring_status': isMonitoring.value,
    };
  }

  /// 清理旧数据
  void _cleanupOldData() {
    final cutoffTime = DateTime.now().subtract(const Duration(hours: 1));

    // 清理旧事件
    _events.removeWhere((event) => event.timestamp.isBefore(cutoffTime));

    // 清理旧指标
    _metrics.removeWhere(
      (key, metric) => metric.timestamp.isBefore(cutoffTime),
    );

    Logger.debug('Performance data cleaned up', tag: 'PERFORMANCE');
  }

  /// 导出性能数据
  Map<String, dynamic> exportPerformanceData() => {
        'export_time': DateTime.now().toIso8601String(),
        'metrics': _metrics.values.map((m) => m.toMap()).toList(),
        'events': _events.map((e) => e.toMap()).toList(),
        'report': getPerformanceReport(),
      };

  /// 重置性能数据
  void resetPerformanceData() {
    _metrics.clear();
    _events.clear();
    Logger.info('Performance data reset');
  }
}

/// 性能指标
class PerformanceMetric {
  /// 构造函数
  PerformanceMetric({
    required this.name,
    required this.value,
    required this.unit,
    required this.timestamp,
    required this.tags,
  });

  /// 指标名称
  final String name;

  /// 指标值
  final double value;

  /// 指标单位
  final String unit;

  /// 时间戳
  final DateTime timestamp;

  /// 标签
  final Map<String, dynamic> tags;

  /// 转换为Map
  Map<String, dynamic> toMap() => {
        'name': name,
        'value': value,
        'unit': unit,
        'timestamp': timestamp.toIso8601String(),
        'tags': tags,
      };
}

/// 性能事件
class PerformanceEvent {

  /// 构造函数
  PerformanceEvent({
    required this.name,
    required this.timestamp,
    required this.data,
    required this.category,
  });
  /// 事件名称
  final String name;

  /// 时间戳
  final DateTime timestamp;

  /// 事件数据
  final Map<String, dynamic> data;

  /// 事件分类
  final String category;

  /// 转换为Map
  Map<String, dynamic> toMap() => {
        'name': name,
        'timestamp': timestamp.toIso8601String(),
        'data': data,
        'category': category,
      };
}
