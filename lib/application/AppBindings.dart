import 'package:dishdiscover/data/dataSources/remote/homeRemoteDataSource.dart';
import 'package:dishdiscover/data/dataSources/remote/profileRemoteDataSource.dart';
import 'package:dishdiscover/data/repositories/home/homeRepository.dart';
import 'package:dishdiscover/data/repositories/home/homeRepositoryImpl.dart';
import 'package:dishdiscover/data/repositories/profile/profileRepository.dart';
import 'package:dishdiscover/domain/useCases/home/HomeUseCase.dart';
import 'package:dishdiscover/domain/useCases/profile/ProfileUseCase.dart';
import 'package:dishdiscover/presentation/auth/signup/signUpController.dart';
import 'package:dishdiscover/presentation/home/homeController.dart';
import 'package:dishdiscover/presentation/profile/profileController.dart';
import 'package:dishdiscover/presentation/settings/settingsController.dart';
import '../../core/network/apiClient.dart';
import '../../data/dataSources/remote/authRemoteDataSource.dart';
import '../data/repositories/auth/authRepositoriesImpl.dart';
import '../data/repositories/auth/authRepository.dart';
import '../data/repositories/profile/profileRepositoryImpl.dart';
import '../domain/useCases/auth/loginUseCase.dart';
import '../domain/useCases/auth/signUpUseCase.dart';
import '../presentation/auth/login/loginController.dart';
import '../../presentation/splash/splashController.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Initialize SharedPreferences
    Get.putAsync<SharedPreferences>(() async {
      final prefs = await SharedPreferences.getInstance();
      return prefs;
    });

    // Api Client
    Get.lazyPut<ApiClient>(() => ApiClient(), fenix: true);

    // Remote Data Sources
    Get.lazyPut<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(apiClient: Get.find()), fenix: true);
    Get.lazyPut<HomeRemoteDataSource>(() => HomeRemoteDataSourceImpl(apiClient: Get.find()), fenix: true);
    Get.lazyPut<ProfileRemoteDataSource>(() => ProfileRemoteDataSourceImpl(apiClient: Get.find()), fenix: true);

    // Repositories
    Get.lazyPut<AuthRepository>(() => AuthRepositoriesImpl(authRemoteDataSource: Get.find()), fenix: true);
    Get.lazyPut<HomeRepository>(() => HomeRepositoryImpl(homeRemoteDataSource: Get.find()), fenix: true);
    Get.lazyPut<ProfileRepository>(() => ProfileRepositoryImpl(profileRemoteDataSource: Get.find()), fenix: true);

    // Use Cases
    Get.lazyPut<LoginUseCase>(() => LoginUseCase(authRepository: Get.find()), fenix: true);
    Get.lazyPut<SignUpUseCase>(() => SignUpUseCase(authRepository: Get.find()), fenix: true);
    Get.lazyPut<HomeUseCase>(() => HomeUseCase(homeRepository: Get.find()), fenix: true);
    Get.lazyPut<ProfileUseCase>(() => ProfileUseCase(profileRepository: Get.find()), fenix: true);

    // Controllers
    Get.lazyPut<SplashController>(() => SplashController(), fenix: true);
    Get.lazyPut<LoginController>(() => LoginController(loginUseCase: Get.find()), fenix: true);
    Get.lazyPut<SignUpController>(() => SignUpController(signUpUseCase: Get.find()), fenix: true);
    Get.lazyPut<HomeController>(() => HomeController(homeUseCase: Get.find()), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(profileUseCase: Get.find()), fenix: true);
    Get.lazyPut<SettingsController>(() => SettingsController(), fenix: true);
  }
}