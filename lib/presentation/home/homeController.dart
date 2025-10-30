import '../../core/utils/storageService.dart';
import '../../data/models/responses/BaseResponse.dart';
import '../../data/models/responses/CategoryResponse.dart';
import '../../domain/useCases/home/HomeUseCase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/responses/RecipeResponse.dart';
import '../../core/services/hive_service.dart';

class HomeController extends GetxController {
  final HomeUseCase homeUseCase;
  var isLoading = false.obs;
  final StorageService storageService = Get.find<StorageService>();
  final RxList<RecipeResponse> recommendedRecipes = <RecipeResponse>[].obs;
  final RxList<CategoryResponse> categories = <CategoryResponse>[].obs;

  // Filter state management
  var selectedCategories = <String>{}.obs;
  var selectedTimeRanges = <String>{}.obs;
  var selectedDifficultyLevels = <String>{}.obs;
  var selectedDietaryPreferences = <String>{}.obs;

  HomeController({required this.homeUseCase});

  // Filter toggle methods
  void toggleCategory(String category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
  }

  void toggleTimeRange(String timeRange) {
    if (selectedTimeRanges.contains(timeRange)) {
      selectedTimeRanges.remove(timeRange);
    } else {
      selectedTimeRanges.add(timeRange);
    }
  }

  void toggleDifficultyLevel(String level) {
    if (selectedDifficultyLevels.contains(level)) {
      selectedDifficultyLevels.remove(level);
    } else {
      selectedDifficultyLevels.add(level);
    }
  }

  void toggleDietaryPreference(String preference) {
    if (selectedDietaryPreferences.contains(preference)) {
      selectedDietaryPreferences.remove(preference);
    } else {
      selectedDietaryPreferences.add(preference);
    }
  }

  void clearAllFilters() {
    selectedCategories.clear();
    selectedTimeRanges.clear();
    selectedDifficultyLevels.clear();
    selectedDietaryPreferences.clear();
  }

  @override
  void onInit() async {
    super.onInit();
    await HiveService.init();
    await loadCategories();
    await fetchRecipesByCategoryId("", "", 1, 10);
  //   categories.isNotEmpty ? categories.first.id : ""
  }

  @override
  void onReady() {
    super.onReady();
    fetchRecipesByCategoryId("", "", 1, 10);
  }

  @override
  void onClose() {
    HiveService.closeBoxes();
    super.onClose();
  }

  Future<void> loadCategories() async {
    try {
      isLoading.value = true;

      // Try to get categories from local storage first
      final savedCategories = HiveService.getCategories();

      if (savedCategories != null && savedCategories.isNotEmpty) {
        final savedSortedCategories = (savedCategories)..sort((a,b) => a.order.compareTo(b.order));
        categories.value = savedSortedCategories;
      } else {
        // If no local data, fetch from API
        await fetchCategories();
      }
    } catch (e) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showErrorSnackBar('Failed to load categories: ${e.toString()}');
      });
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCategories() async {
    try {
      isLoading(true);
      final response = await homeUseCase.categories();

      if (response.code == 200 || response.code == 201) {
        final categoriesList = response.data ?? [];

        if (categoriesList.isNotEmpty) {
          final sortedList = (categoriesList)..sort((a,b) => a.order.compareTo(b.order));
          categories.assignAll(sortedList);

          // Save to local storage
          await HiveService.saveCategories(categoriesList);
        } else {
        }
      } else {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showErrorSnackBar('API Error: ${response.message}');
        });
      }
    } catch (e, stackTrace) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showErrorSnackBar('Failed to fetch categories: ${e.toString()}');
      });
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchRecipesByCategoryId(
      String? categoryId,
      String? recipeId,
      int? page,
      int? limit) async
  {
    try {
      isLoading(true);
      final BaseResponse<List<RecipeResponse>> response =
          await homeUseCase.getRecipeByCategoryId(categoryId, recipeId, page, limit);

      if (response.code == 200 || response.code == 201) {
        debugPrint("✅ Recipe Success: ${response.message}");
        debugPrint("🔑 data: ${response.data}");
        debugPrint("🔑 Images: ${response.data?.map((e) => e.recipeImages).toList()}");

        // Assume you retrieve cookingLevel from local user profile
        final userCookingLevel = storageService.getString('user_experience')?.toLowerCase() ?? 'beginner';

        final List<RecipeResponse> allRecipes = response.data ?? [];

        List<RecipeResponse> sortedRecipes = [];

        switch (userCookingLevel.toLowerCase()) {
          case 'beginner':
            sortedRecipes = [
              ...allRecipes.where((r) => r.difficultyLevel.toLowerCase() == 'easy'),
              ...allRecipes.where((r) => r.difficultyLevel.toLowerCase() == 'medium'),
              ...allRecipes.where((r) => r.difficultyLevel.toLowerCase() == 'hard'),
            ];
            break;
          case 'intermediate':
            sortedRecipes = [
              ...allRecipes.where((r) => ['easy', 'medium'].contains(r.difficultyLevel.toLowerCase())),
              ...allRecipes.where((r) => r.difficultyLevel.toLowerCase() == 'hard'),
            ];
            break;
          case 'expert':
            sortedRecipes = allRecipes; // No filtering, show all mixed
            break;
          default:
            sortedRecipes = allRecipes;
        }

        recommendedRecipes.assignAll(sortedRecipes.take(5).toList());
      } else {
        showErrorSnackBar(response.message);
      }
    } catch (e) {
      debugPrint("❌ Error: $e");
      showErrorSnackBar("Something went wrong!");
    } finally {
      isLoading(false);
    }
  }

  void showErrorSnackBar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  void toggleFavourite(String recipeId) {
    int index =
        recommendedRecipes.indexWhere((recipe) => recipe.id == recipeId);
    if (index != -1) {
      // recommendedRecipes[index].isFavorite =
      //     !recommendedRecipes[index].isFavorite;
      recommendedRecipes.refresh(); // <-- Notify UI update
    }
  }

  Future<void> refreshCategories() async {
    await fetchCategories();
  }
}
