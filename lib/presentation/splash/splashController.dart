import 'package:get/get.dart';
import '../../application/AppPages.dart';
import '../../core/network/apiClient.dart';
import '../../core/utils/storageService.dart';
import '../auth/login/loginController.dart';

class SplashController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    startDelay();
  }

  void startDelay() {
    Future.delayed(const Duration(seconds: 2), goNext);
  }

  void goNext() async {
    bool? isUserLoggedIn = await _storageService.getBool("isUserLoggedIn");

    if (isUserLoggedIn == true) {
      Get.offAllNamed(AppPages.BOTTOMNAV);
    }
    else {
      Get.offAllNamed(AppPages.LOGIN);
    }
  }
}