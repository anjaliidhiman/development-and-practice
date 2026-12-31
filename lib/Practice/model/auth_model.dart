class AuthModel {
  String? username;
  String? password;

  AuthModel({this.username, this.password});

  AuthModel.fromJson(Map<String, dynamic> json) {
    if (json["username"] is String) {
      username = json["username"];
    }
    if (json["password"] is String) {
      password = json["password"];
    }
  }

  static List<AuthModel> fromList(List<Map<String, dynamic>> list) {
    return list.map(AuthModel.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["username"] = username;
    _data["password"] = password;
    return _data;
  }
}
