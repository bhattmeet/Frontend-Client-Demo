import 'dart:io';

import 'package:dishdiscover/data/dataSources/remote/homeRemoteDataSource.dart';
import 'package:dishdiscover/data/models/responses/BaseResponse.dart';
import 'package:dishdiscover/data/models/responses/CategoryResponse.dart';
import 'package:dishdiscover/data/models/responses/RecipeResponse.dart';
import 'package:dishdiscover/data/repositories/home/homeRepository.dart';
import 'package:get/get.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDataSource homeRemoteDataSource;

  HomeRepositoryImpl({required this.homeRemoteDataSource});

  @override
  Future<BaseResponse<List<CategoryResponse>>> categories() async {
    return await homeRemoteDataSource.categories();
  }

  @override
  Future<BaseResponse<List<RecipeResponse>>> getRecipeByCategoryId(
      String? categoryId,
      String? recipeId,
      int? page,
      int? limit
      ) async {
    return await homeRemoteDataSource.getRecipeByCategoryId(categoryId, recipeId, page, limit);
  }

  @override
  Future<BaseResponse<RecipeResponse>> createRecipe(String recipeTitle, RxString selectedLanguage,
      String category, RxList<File> selectedImages, String recipeDescription,
      RxList<Ingredient> ingredients, RxList<Instruction> instructions,
      RxInt servingCount, String prepTime, String cookTime) async {
    return await homeRemoteDataSource.createRecipe(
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