class ApiEndPoints {
  static const String login = "/api/auth/login";
  static const String signUp = "/api/auth/register";
  static const String refreshToken = "/api/auth/refreshToken";
  static const String categories = "/api/app/categories";
  static const String createRecipe = "/api/app/createRecipe";
  static String updateRecipe(String id) => "/api/app/updateRecipe/$id";
  static String deleteRecipe(String id) => "/api/app/deleteRecipe/$id";
  static const String getRecipeByCategoryId = "/api/app/getRecipe";
  static const String getProfile = "/api/app/profile";
  static const String updateProfile = "/api/app/updateProfile";
}