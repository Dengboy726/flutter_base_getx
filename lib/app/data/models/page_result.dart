/// 分页结果模型
class PageResult<T> {
  /// 分页结果模型构造函数
  PageResult({required this.list, required this.page, required this.total});

  /// 分页结果模型工厂构造函数
  factory PageResult.fromJson(Map<String, dynamic> json) => PageResult(
        list: json['list'] as List<T>,
        page: json['page'] as int,
        total: json['total'] as int,
      );

  /// 分页结果模型转换为 JSON
  Map<String, dynamic> toJson() => {
        'list': list,
        'page': page,
        'total': total,
      };

  /// 分页结果列表
  final List<T> list;

  /// 分页结果页码
  final int page;

  /// 分页结果总页数
  final int total;
}
