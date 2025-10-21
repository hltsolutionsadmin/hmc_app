class RolePostModel {
  RolePostModel({
    required this.role,
    required this.message,
  });

  final String? role;
  final String? message;

  factory RolePostModel.fromJson(Map<String, dynamic> json) {
    return RolePostModel(
      role: json["role"],
      message: json["message"],
    );
  }
}
