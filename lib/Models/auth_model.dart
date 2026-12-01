class AuthModel {
  bool status;
  String message;
  Map? data;

  AuthModel({required this.status, required this.message, this.data});

  factory AuthModel.fromJSon(Map<String, dynamic> json) {
    return AuthModel(
      status: json["status"],
      message: json["message"],
      data: json["data"],
    );
  }
}