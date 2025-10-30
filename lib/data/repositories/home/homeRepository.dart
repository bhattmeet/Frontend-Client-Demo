import 'dart:io';
import 'package:dishdiscover/data/models/responses/BaseResponse.dart';
import 'package:dishdiscover/data/models/responses/CategoryResponse.dart';
import 'package:dishdiscover/data/models/responses/RecipeResponse.dart';
import 'package:dishdiscover/data/models/responses/RecipeResponse.dart';
import 'package:get/get.dart';

abstract class HomeRepository {
  Future<BaseResponse<List<CategoryResponse>>> categories();
  Future<BaseResponse<List<RecipeResponse>>> getRecipeByCategoryId(
      String? categoryId,
      String? recipeId,
      int? page,
      int? limit
      );
  Future<BaseResponse<RecipeResponse>> createRecipe(String recipeTitle, RxString selectedLanguage,
      String category, RxList<File> selectedImages, String recipeDescription,
      RxList<Ingredient> ingredients, RxList<Instruction> instructions,
      RxInt servingCount, String prepTime, String cookTime);
}