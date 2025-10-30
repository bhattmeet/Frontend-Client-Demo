import 'package:dishdiscover/application/AppPages.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/storageService.dart';
import '../../../data/models/responses/BaseResponse.dart';
import '../../../data/models/responses/SignUpResponse.dart';
import '../../../domain/useCases/auth/signUpUseCase.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final SignUpUseCase signUpUseCase;
  RxBool isLoading = false.obs;

  SignUpController({required this.signUpUseCase});

  // TextEditing Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();

  // Password Visibility
  var isPasswordHidden = false.obs;

  // Remember Me Checkbox
  var isRememberMeChecked = false.obs;

  // Skill Level
  final List<String> skillLevels = ["Beginner", "Intermediate", "Expert"];
  RxString selectedSkillLevel = "".obs;

  @override
  void onInit() {
    super.onInit();
    selectedSkillLevel.value = skillLevels.first;
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRememberMe() {
    isRememberMeChecked.value = !isRememberMeChecked.value;
  }

  void updateSkillLevel(String skillLevel) {
    selectedSkillLevel.value = skillLevel;
  }

  Future<void> signUp(String userName, String email, String password,
      String cookingLevel) async {
    if (!validateInputs(userName, email, password, cookingLevel)) return;

    emailController.text = "";
    passwordController.text = "";
    userNameController.text = "";
    selectedSkillLevel.value = "";

    isLoading(true);
    try {
      final StorageService storageService = Get.find<StorageService>();
      final BaseResponse<SignUpResponse> response =
          await signUpUseCase.execute(email, password, userName, cookingLevel);

      if (response.code == 200 || response.code == 201) {
        // Save isUserLoggedIn to storage (Shared Preferences or Secure Storage)
        await storageService.saveBool("isUserLoggedIn", true);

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

  bool validateInputs(String userName, String email, String password,
      String cookingLevel) {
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

    if (userName.isEmpty) {
      showErrorSnackBar("Username cannot be empty");
      return false;
    }

    if (cookingLevel.isEmpty) {
      showErrorSnackBar("Cooking level cannot be empty");
      return false;
    }

    return true;
  }

  void showErrorSnackBar(String message) {
    Get.snackbar(
      "Error",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

}
