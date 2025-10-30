import 'dart:io';

import 'package:dishdiscover/domain/useCases/home/HomeUseCase.dart';
import 'package:dishdiscover/presentation/home/homeController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/services/hive_service.dart';
import '../../core/utils/storageService.dart';
import '../../core/utils/utils.dart';
import '../../data/models/responses/BaseResponse.dart';
import '../../data/models/responses/CategoryResponse.dart';
import '../../data/models/responses/RecipeResponse.dart';

class NewRecipeController extends GetxController {
  final HomeUseCase homeUseCase;
  RxBool isLoading = false.obs;
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final ingredientInputController = TextEditingController();
  final instructionInputController = TextEditingController();
  RxString selectedLanguage = 'English'.obs;
  Rx<CategoryResponse?> selectedCategory = Rx<CategoryResponse?>(null);
  final ingredientControllers = <TextEditingController>[].obs;
  final ingredientFocusNodes = <FocusNode>[].obs;
  final ingredients = <Ingredient>[].obs;
  final stepControllers = <TextEditingController>[].obs;
  final stepFocusNodes = <FocusNode>[].obs;
  final instructions = <Instruction>[].obs;
  final selectedImage = Rxn<File>();
  final selectedImages = <File>[].obs;
  final ImagePicker _picker = ImagePicker();
  RxInt servingCount = 1.obs;
  RxInt prepHours = 0.obs;
  RxInt prepMinutes = 0.obs;
  RxInt cookHours = 0.obs;
  RxInt cookMinutes = 0.obs;
  final RxList<CategoryResponse> categories = <CategoryResponse>[].obs;

  NewRecipeController({required this.homeUseCase});

  @override
  void onInit() {
    super.onInit();
    ingredientControllers.add(TextEditingController());
    ingredientFocusNodes.add(FocusNode());
    stepControllers.add(TextEditingController());
    stepFocusNodes.add(FocusNode());
    loadCategories();
  }

  void addIngredientField() {
    ingredientControllers.add(TextEditingController());
    final node = FocusNode();
    ingredientFocusNodes.add(node);
    Future.delayed(Duration(milliseconds: 100), () {
      node.requestFocus();
    });
  }

  void addStepField() {
    stepControllers.add(TextEditingController());
    final node = FocusNode();
    stepFocusNodes.add(node);
    Future.delayed(Duration(milliseconds: 100), () {
      node.requestFocus();
    });
  }

  Future<void> pickImage(ImageSource source) async {
    final picked = await _picker.pickImage(source: source);
    if (picked != null) {
      selectedImage.value = File(picked.path);
    }
  }

  Future<void> pickImagesFromGallery() async {
    final pickedFiles = await _picker.pickMultiImage();
    final newImages = pickedFiles.map((e) => File(e.path)).toList();
    if (selectedImages.length + newImages.length <= 5) {
      selectedImages.addAll(newImages);
    } else {
      int availableSlots = 5 - selectedImages.length;
      selectedImages.addAll(newImages.take(availableSlots));
    }
    }

  Future<void> pickImageFromCamera() async {
    final picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked != null && selectedImages.length < 5) {
      selectedImages.add(File(picked.path));
    }
  }

  void removeImage(File image) {
    selectedImages.remove(image);
  }

  void removeSelectedImage() {
    selectedImage.value = null;
  }

  String get formattedPrepTime {
    final hours = prepHours.value;
    final minutes = prepMinutes.value;

    if (hours == 0 && minutes == 0) return "";

    final hourStr = hours > 0 ? "$hours hour${hours > 1 ? 's' : ''}" : "";
    final minuteStr = minutes > 0 ? "$minutes min" : "";

    return [hourStr, minuteStr].where((s) => s.isNotEmpty).join(" ");
  }

  String get formattedCookTime {
    final hours = cookHours.value;
    final minutes = cookMinutes.value;

    if (hours == 0 && minutes == 0) return "";

    final hourStr = hours > 0 ? "$hours hour${hours > 1 ? 's' : ''}" : "";
    final minuteStr = minutes > 0 ? "$minutes min" : "";

    return [hourStr, minuteStr].where((s) => s.isNotEmpty).join(" ");
  }

  void addIngredient() {
    final input = ingredientInputController.text.trim();
    if (input.isNotEmpty) {
      ingredients.add(
        Ingredient(order: ingredients.length + 1, name: input),
      );
      ingredientInputController.clear();
    }
  }

  void addInstruction() {
    final input = instructionInputController.text.trim();
    if (input.isNotEmpty) {
      instructions.add(
        Instruction(order: instructions.length + 1, description: input),
      );
      instructionInputController.clear();
    }
  }

  void showImagePicker(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () {
                Get.back();
                pickImageFromCamera();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                Get.back();
                pickImagesFromGallery();
              },
            ),
          ],
        ),
      ),
    );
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
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showErrorSnackBar('No categories found.');
        });
      }
    } catch (e) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showErrorSnackBar('Failed to load categories: ${e.toString()}');
      });
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveRecipe(String recipeTitle, RxString selectedLanguage, String category, RxList<File> selectedImages,
      String recipeDescription, RxList<Ingredient> ingredients, RxList<Instruction> instructions,
      RxInt servingCount, String prepTime, String cookTime) async {

    if (!validateInputs(recipeTitle, selectedLanguage, selectedImages,
        recipeDescription, ingredients, instructions, servingCount,
        prepTime, cookTime)) { return; }

    isLoading(true);
    try {
      final BaseResponse<RecipeResponse> response = await homeUseCase.createRecipe(
        recipeTitle,
        selectedLanguage,
        category,
        selectedImages,
        recipeDescription,
        ingredients,
        instructions,
        servingCount,
        prepTime,
        cookTime,
      );

      if (response.code == 200 || response.code == 201) {
        // go back after saving
        Get.back();
      } else {
        showErrorSnackBar(response.message);
      }
    } catch (e) {
      showErrorSnackBar("SignUp Failed");
    } finally {
      isLoading(false);
    }
  }

  bool validateInputs(String recipeTitle, RxString selectedLanguage,  RxList<File> selectedImages,
      String recipeDescription, RxList<Ingredient> ingredients, RxList<Instruction> instructions,
      RxInt servingCount, String prepTime, String cookTime) {

    if (recipeTitle.isEmpty) {
      showErrorSnackBar("Recipe title cannot be empty");
      return false;
    }

    if (recipeDescription.isEmpty) {
      showErrorSnackBar("Recipe description cannot be empty");
      return false;
    }

    if (ingredients.isEmpty) {
      showErrorSnackBar("Add at least one ingredient");
      return false;
    }

    if (instructions.isEmpty) {
      showErrorSnackBar("Add at least one instruction");
      return false;
    }

    if (servingCount.value == 0) {
      showErrorSnackBar("Serving count cannot be zero");
      return false;
    }

    if (prepTime.isEmpty) {
      showErrorSnackBar("Prep time cannot be empty");
      return false;
    }

    if (cookTime.isEmpty) {
      showErrorSnackBar("Cook time cannot be empty");
      return false;
    }

    if (selectedImages.isEmpty) {
      showErrorSnackBar("Add at least one image");
      return false;
    }

    if (selectedImages.length > 5) {
      showErrorSnackBar("You can only add up to 5 images");
      return false;
    }

    if (ingredients.any((ingredient) => ingredient.name.isEmpty)) {
      showErrorSnackBar("All ingredients must have a name");
      return false;
    }

    if (instructions.any((instruction) => instruction.description.isEmpty)) {
      showErrorSnackBar("All instructions must have a description");
      return false;
    }

    return true;
  }

  @override
  void onClose() {
    titleController.dispose();
    for (var controller in ingredientControllers) {
      controller.dispose();
    }
    for (var node in ingredientFocusNodes) {
      node.dispose();
    }
    for (var controller in stepControllers) {
      controller.dispose();
    }
    for (var node in stepFocusNodes) {
      node.dispose();
    }
    super.onClose();
  }
}