import 'package:dishdiscover/application/AppPages.dart';
import 'package:dishdiscover/core/utils/appConstants.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/storageService.dart';
import '../../../core/utils/utils.dart';
import '../../../data/models/responses/BaseResponse.dart';
import '../../../data/models/responses/LoginResponse.dart';
import '../../../domain/useCases/auth/loginUseCase.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final LoginUseCase loginUseCase;
  RxBool isLoading = false.obs;

  LoginController({required this.loginUseCase});

  // TextEditing Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();

  // Password Visibility
  var isPasswordHidden = false.obs;

  // Remember Me Checkbox
  var isRememberMeChecked = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRememberMe() {
    isRememberMeChecked.value = !isRememberMeChecked.value;
  }

  Future<void> login(String email, String password) async {
    if (!validateInputs(email, password)) return;

    emailController.text = "";
    passwordController.text = "";

    isLoading(true);
    try {
      final StorageService _storageService = Get.find<StorageService>();
      final BaseResponse<LoginResponse> response = await loginUseCase.execute(email, password);

      if (response.code == 200 || response.code == 201) {
        String? apiTokenKey = response.data?.apiToken;

        // Save isUserLoggedIn to storage (Shared Preferences or Secure Storage)
        await _storageService.saveBool("isUserLoggedIn", true);
        await _storageService.saveString(AppConstants.apiTokenKey, apiTokenKey!);

        // Navigate to home screen
        Get.offAllNamed(AppPages.BOTTOMNAV);
      } else {
        showErrorSnackBar(response.message);
      }
    } catch (e) {
      showErrorSnackBar("SignUp Failed");
    } finally {
      isLoading(false);
    }
  }

  bool validateInputs(String email, String password) {
    if (email.isEmpty) {
      showErrorSnackBar("Email cannot be empty");
      return false;
    }

    if (!GetUtils.isEmail(email)) {
      showErrorSnackBar("Invalid email format");
      return false;
    }

    if (password.isEmpty) {
      showErrorSnackBar("Password cannot be empty");
      return false;
    }

    if (password.length < 6) {
      showErrorSnackBar("Password must be at least 6 characters long");
      return false;
    }

    return true;
  }
}
