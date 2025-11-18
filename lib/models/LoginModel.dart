import 'dart:convert';

LoginModels loginModelsFromJson(String str) => LoginModels.fromJson(json.decode(str));

String loginModelsToJson(LoginModels data) => json.encode(data.toJson());

class LoginModels {
    bool status;
    String message;
    String token;

    LoginModels({
        required this.status,
        required this.message,
        required this.token,
    });

    factory LoginModels.fromJson(Map<String, dynamic> json) => LoginModels(
        status: json["status"],
        message: json["message"],
        token: json["token"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "token": token,
    };
}
