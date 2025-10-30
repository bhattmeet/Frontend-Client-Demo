class UserProfileResponse {
  final String uid;
  final String email;
  final String userName;
  final String cookingLevel;
  final int? recipeCount;
  final int? favouriteCount;
  final int? followerCount;

  UserProfileResponse({
    required this.uid,
    required this.email,
    required this.userName,
    required this.cookingLevel,
    required this.recipeCount,
    required this.favouriteCount,
    required this.followerCount,
  });

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) {
    return UserProfileResponse(
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      userName: json['userName'] ?? '',
      cookingLevel: json['cookingLevel'] ?? '',
      recipeCount: json['recipeCount'] ?? 0,
      favouriteCount: json['favouriteCount'] ?? 0,
      followerCount: json['followerCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'userName': userName,
      'cookingLevel': cookingLevel,
      'recipeCount': recipeCount,
      'favouriteCount': favouriteCount,
      'followerCount': followerCount,
    };
  }
}