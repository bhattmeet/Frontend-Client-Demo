import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import '../../../core/utils/utils.dart';
import 'package:http_parser/http_parser.dart';
import 'package:get/get.dart';
import '../../../core/network/apiEndPoints.dart';
import '../../../core/network/apiClient.dart';
import '../../models/requests/CreateRecipeRequest.dart';
import '../../models/responses/BaseResponse.dart';
import '../../models/responses/CategoryResponse.dart';
import '../../models/responses/RecipeResponse.dart';

abstract class HomeRemoteDataSource {
  Future<BaseResponse<List<CategoryResponse>>> categories();
  Future<BaseResponse<List<RecipeResponse>>> getRecipeByCategoryId(String? categoryId, String? recipeId,
      int? page, int? limit);
  Future<BaseResponse<RecipeResponse>> createRecipe(String recipeTitle, RxString selectedLanguage,
      String category, RxList<File> selectedImages,
      String recipeDescription, RxList<Ingredient> ingredients, RxList<Instruction> instructions,
      RxInt servingCount, String prepTime, String cookTime);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiClient apiClient;

  HomeRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<BaseResponse<List<CategoryResponse>>> categories() async {
    final response = await apiClient.get(ApiEndPoints.categories);
    return BaseResponse<List<CategoryResponse>>.fromJson(
      response.data,
      (json) => (json as List)
          .map((e) => CategoryResponse.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<BaseResponse<List<RecipeResponse>>> getRecipeByCategoryId(
      String? categoryId,
      String? recipeId,
      int? page,
      int? limit
      ) {
    final response = apiClient.get(
        ApiEndPoints.getRecipeByCategoryId,
        queryParameters: {
          "categoryId": categoryId ?? "",
          "recipeId": recipeId ?? "",
          "page": page ?? 1,
          "limit": limit ?? 10,
        },
    );
    return response.then((res) => BaseResponse<List<RecipeResponse>>.fromJson(
      res.data,
      (json) => (json as List)
          .map((e) => RecipeResponse.fromJson(e))
          .toList(),
    ));
  }

  @override
  Future<BaseResponse<RecipeResponse>> createRecipe(
    String recipeTitle,
    RxString selectedLanguage,
    String category,
    RxList<File> selectedImages,
    String recipeDescription,
    RxList<Ingredient> ingredients,
    RxList<Instruction> instructions,
    RxInt servingCount,
    String prepTime,
    String cookTime,
  ) async {
    debugPrint("Images: ${selectedImages.map((e) => e.path).join(', ')}");
    final formData = dio.FormData.fromMap({
      "recipeTitle": recipeTitle,
      "recipeLanguage": selectedLanguage.value,
      "category": category,
      "description": recipeDescription,
      "ingredients": jsonEncode(
          ingredients.map((e) => IngredientMapper(e).toRequest().toJson()).toList()),
      "steps": jsonEncode(
          instructions.map((e) => InstructionMapper(e).toRequest().toJson()).toList()),
      "servingCount": servingCount.value.toString(),
      "prepTime": prepTime,
      "cookTime": cookTime,
      "recipeImages": [
        for (final file in selectedImages)
          dio.MultipartFile.fromBytes(
            file.readAsBytesSync(),
            filename: file.path.split('/').last,
            contentType: MediaType(
              getMimeType(file).split('/')[0],
              getMimeType(file).split('/')[1],
            ),
          )
      ],
    });

    final response = await apiClient.post(
      ApiEndPoints.createRecipe,
      body: formData,
    );

    return BaseResponse<RecipeResponse>.fromJson(
      response.data,
      (json) => RecipeResponse.fromJson(json),
    );
  }
}
