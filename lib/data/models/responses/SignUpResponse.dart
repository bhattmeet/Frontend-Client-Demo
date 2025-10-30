class SignUpResponse {
  final String token;
  final User user;

  SignUpResponse({required this.token, required this.user});

  factory SignUpResponse.fromJson(Map<String, dynamic> json) {
    return SignUpResponse(
      token: json["token"] ?? "",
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