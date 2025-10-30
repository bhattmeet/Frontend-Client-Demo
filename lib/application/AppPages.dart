import 'package:dishdiscover/presentation/profile/EditProfileScreen.dart';
import 'package:dishdiscover/presentation/profile/ProfileScreen.dart';
import '../presentation/auth/login/loginScreen.dart';
import '../presentation/auth/signup/signUpScreen.dart';
import '../presentation/bottomNav/bottomNavScreen.dart';
import '../presentation/home/homeScreen.dart';
import '../presentation/newRecipe/NewRecipeScreen.dart';
import '../presentation/settings/settingsScreen.dart';
import '../presentation/splash/splashScreen.dart';
import 'package:get/get.dart';

class AppPages {
  static const SPLASH = "/splash";
  static const LOGIN = "/login";
  static const SIGNUP = "/signup";
  static const BOTTOMNAV = "/bottomNav";
  static const HOME = "/home";
  static const NEW_RECIPE = "/newRecipe";
  static const PROFILE = "/profile";
  static const SETTINGS = "/settings";
  static const EDITPROFILE = "/editProfile";

  static final routes = [
    GetPage(
        name: SPLASH,
        page: () => SplashScreen()
    ),
    GetPage(
        name: LOGIN,
        page: () => LoginScreen()
    ),
    GetPage(
        name: SIGNUP,
        page: () => SignUpScreen()
    ),
    GetPage(
        name: BOTTOMNAV,
        page: () => BottomNavScreen()
    ),
    GetPage(
        name: HOME,
        page: () => HomeScreen()
    ),
    GetPage(
        name: NEW_RECIPE,
        page: () => NewRecipeScreen()
    ),
    GetPage(
        name: PROFILE,
        page: () => const ProfileScreen()
    ),
    GetPage(
        name: SETTINGS,
        page: () => const SettingsScreen()
    ),
    GetPage(
        name: EDITPROFILE,
        page: () => const EditProfileScreen()
    ),
  ];
}