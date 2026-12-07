class Auth {
  final bool status;
  final String message;
  final Map? data;

  new({required this.status, required this.message, required this.data});

  factory Auth.fromJson(Map<String, dynamic> json) {
    return Auth(
      status: json["status"],
      message: json["message"],
      data: json["data"],
    );
  }
}
