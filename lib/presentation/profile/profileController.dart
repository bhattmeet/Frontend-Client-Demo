import '../../data/models/responses/UserProfileResponse.dart';
import '../../application/AppPages.dart';
import '../../core/utils/utils.dart';
import '../../domain/useCases/profile/ProfileUseCase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/utils/storageService.dart';

class ProfileController extends GetxController {
  final ProfileUseCase profileUseCase;
  final StorageService storageService = Get.find<StorageService>();
  final ImagePicker _picker = ImagePicker();
  var isLoading = false.obs;
  final Rxn<UserProfileResponse> userProfile = Rxn<UserProfileResponse>();
  // User profile observables
  var userName = 'Chef'.obs;
  var userEmail = 'chef@example.com'.obs;
  var userExperience = 'Beginner'.obs;
  var userImageUrl = ''.obs;
  var recipesCreated = 1.obs;
  var favoriteRecipes = 1.obs;
  var followersCount = 1.obs;
  // Skill levels list
  final List<String> skillLevels = ["Beginner", "Intermediate", "Expert"];

  ProfileController({required this.profileUseCase});
  
  @override
  void onInit() {
    super.onInit();
    fetchUserProfile();
    // Ensure userExperience matches one of the skill levels
    if (!skillLevels.contains(userExperience.value)) {
      userExperience.value = skillLevels.first;
    }
  }
  
  void updateProfile({
    String? name,
    String? email,
    String? experience,
    String? imageUrl,
  }) {
    if (name != null) {
      userName.value = name;
      storageService.saveString('user_name', name);
    }
    if (email != null) {
      userEmail.value = email;
      storageService.saveString('user_email', email);
    }
    if (experience != null) {
      userExperience.value = experience;
      storageService.saveString('user_experience', experience);
    }
    if (imageUrl != null) {
      userImageUrl.value = imageUrl;
      storageService.saveString('user_image_url', imageUrl);
    }
  }
  
  String get experienceLevel {
    if (recipesCreated.value < 5) return 'Beginner Chef';
    if (recipesCreated.value < 15) return 'Home Cook';
    if (recipesCreated.value < 30) return 'Kitchen Expert';
    return 'Master Chef';
  }
  
  double get experienceProgress {
    if (recipesCreated.value < 5) return recipesCreated.value / 5;
    if (recipesCreated.value < 15) return (recipesCreated.value - 5) / 10;
    if (recipesCreated.value < 30) return (recipesCreated.value - 15) / 15;
    return 1.0;
  }

  void incrementRecipesCreated() {
    recipesCreated.value++;
    storageService.saveInt('recipes_created', recipesCreated.value);
  }

  void incrementFavoriteRecipes() {
    favoriteRecipes.value++;
    storageService.saveInt('favorite_recipes', favoriteRecipes.value);
  }

  void incrementFollowers() {
    followersCount.value++;
    storageService.saveInt('followers_count', followersCount.value);
  }

  void decrementFollowers() {
    if (followersCount.value > 0) {
      followersCount.value--;
      storageService.saveInt('followers_count', followersCount.value);
    }
  }

  void logout() {
    storageService.clearAll();
    Get.offAllNamed(AppPages.LOGIN);
  }

  void updateUserName(String name) {
    userName.value = name;
    storageService.saveString('user_name', name);
  }

  void updateUserExperience(String experience) {
    userExperience.value = experience;
    storageService.saveString('user_experience', experience);
  }

  void updateUserBio(String bio) {
    storageService.saveString('user_bio', bio);
  }

  void updateProfileImage(String imageUrl) {
    userImageUrl.value = imageUrl;
    storageService.saveString('user_image_url', imageUrl);
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        // Here you would typically upload the image to your server
        // For now, we'll just update the local image URL
        updateProfileImage(image.path);
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to pick image',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> fetchUserProfile() async {
    try {
      isLoading(true);
      final response = await profileUseCase.getProfile();

      if (response.code == 200 || response.code == 201) {
        final data = response.data;
        userName.value = data?.userName ?? 'Chef';
        userEmail.value = data?.email ?? 'chef@example.com';
        userExperience.value = data?.cookingLevel ?? 'Beginner';
        recipesCreated.value = data?.recipeCount as int;
        favoriteRecipes.value = data?.favouriteCount as int;
        followersCount.value = data?.followerCount as int;
        storageService.saveString('user_experience', userExperience.value);
      } else {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showErrorSnackBar('Failed to fetch profile: ${response.message}');
        });
      }
    } catch (e) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showErrorSnackBar('Failed to fetch categories: ${e.toString()}');
      });
    } finally {
      isLoading(false);
    }
  }
} 