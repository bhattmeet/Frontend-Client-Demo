class LoginResponse {
  final String accessToken;
  final String apiToken;
  final String refreshToken;
  final User user;

  LoginResponse({
    required this.accessToken,
    required this.apiToken,
    required this.refreshToken,
    required this.user});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json["accessToken"] ?? "",
      apiToken: json["apiToken"] ?? "",
      refreshToken: json["refreshToken"] ?? "",
      user: User.fromJson(json["user"] ?? {}),
    );
  }
}

class User {
  final String email;
  final String userName;
  final String cookingLevel;

  User({
    required this.email,
    required this.userName,
    required this.cookingLevel,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json["email"] ?? "",
      userName: json["userName"] ?? "",
      cookingLevel: json["cookingLevel"] ?? "",
    );
  }
}