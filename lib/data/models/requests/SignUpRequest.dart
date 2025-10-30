class SignUpRequest {
  final String email;
  final String password;
  final String userName;
  final String cookingLevel;

  SignUpRequest({required this.email, required this.password, required this.userName, required this.cookingLevel});

  // Convert Model to JSON
  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "password": password,
      "userName": userName,
      "cookingLevel": cookingLevel,
    };
  }
}