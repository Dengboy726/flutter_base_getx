/// 用户信息模型
class UserInfo {
  /// 构造函数
  const UserInfo({
    required this.id,
    required this.superAdmin,
    required this.username,
    required this.realName,
    required this.gender,
    required this.mobile,
    required this.email,
    required this.avatar,
    required this.orgName,
    required this.postNameList,
    required this.createTime,
  });

  /// 从JSON创建用户信息
  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        id: json['id']?.toString() ?? '',
        superAdmin: json['superAdmin'] ?? 0,
        username: json['username'] ?? '',
        realName: json['realName'] ?? '',
        gender: json['gender'] ?? 0,
        mobile: json['mobile'] ?? '',
        email: json['email'] ?? '',
        avatar: json['avatar'] ?? '',
        orgName: json['orgName'] ?? '',
        postNameList: List<String>.from(json['postNameList'] ?? []),
        createTime: json['createTime'] ?? '',
      );

  /// 用户ID
  final String id;

  /// 是否为超级管理员
  final int superAdmin;

  /// 用户名
  /// 用户名
  final String username;

  /// 真实姓名
  final String realName;

  /// 性别
  final int gender;

  /// 手机号
  final String mobile;

  /// 邮箱
  final String email;

  /// 头像
  final String avatar;

  /// 组织名称
  final String orgName;

  /// 岗位列表
  final List<String> postNameList;

  /// 创建时间
  final String createTime;

  /// 转换为JSON
  Map<String, dynamic> toJson() => {
        'id': id,
        'superAdmin': superAdmin,
        'username': username,
        'realName': realName,
        'gender': gender,
        'mobile': mobile,
        'email': email,
        'avatar': avatar,
        'orgName': orgName,
        'postNameList': postNameList,
        'createTime': createTime,
      };

  /// 复制并更新字段
  UserInfo copyWith({
    String? id,
    int? superAdmin,
    String? username,
    String? realName,
    int? gender,
    String? mobile,
    String? email,
    String? avatar,
    String? orgName,
    List<String>? postNameList,
    String? createTime,
  }) =>
      UserInfo(
        id: id ?? this.id,
        superAdmin: superAdmin ?? this.superAdmin,
        username: username ?? this.username,
        realName: realName ?? this.realName,
        gender: gender ?? this.gender,
        mobile: mobile ?? this.mobile,
        email: email ?? this.email,
        avatar: avatar ?? this.avatar,
        orgName: orgName ?? this.orgName,
        postNameList: postNameList ?? this.postNameList,
        createTime: createTime ?? this.createTime,
      );
}
