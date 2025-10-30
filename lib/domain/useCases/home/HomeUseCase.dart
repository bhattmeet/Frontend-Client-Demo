import 'dart:io';
import 'package:get/get.dart';
import '../../../data/models/responses/RecipeResponse.dart';
import '../../../data/repositories/home/homeRepository.dart';
import '../../../data/models/responses/BaseResponse.dart';
import '../../../data/models/responses/CategoryResponse.dart';

class HomeUseCase {
  final HomeRepository homeRepository;

  HomeUseCase({required this.homeRepository});

  Future<BaseResponse<List<CategoryResponse>>> categories() async {
    return await homeRepository.categories();
  }

  Future<BaseResponse<List<RecipeResponse>>> getRecipeByCategoryId(
      String? categoryId,
      String? recipeId,
      int? page,
      int? limit
      ) async {
    return await homeRepository.getRecipeByCategoryId(categoryId, recipeId, page, limit);
  }

  Future<BaseResponse<RecipeResponse>> createRecipe(String recipeTitle, RxString selectedLanguage, String category,
      RxList<File> selectedImages, String recipeDescription, RxList<Ingredient> ingredients,
      RxList<Instruction> instructions, RxInt servingCount, String prepTime, String cookTime) async {
    return await homeRepository.createRecipe(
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
  }

}