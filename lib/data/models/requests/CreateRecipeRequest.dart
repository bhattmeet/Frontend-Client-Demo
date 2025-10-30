import '../responses/RecipeResponse.dart';

class CreateRecipeRequest {
  final String recipeTitle;
  final String recipeLanguage;
  final String category;
  final String description;
  final List<IngredientRequest> ingredientsRequest;
  final List<InstructionRequest> stepsRequest;
  final List<String> recipeImages;
  final String servingCount;
  final String prepTime;
  final String cookTime;

  CreateRecipeRequest({
    required this.recipeTitle,
    required this.recipeLanguage,
    required this.category,
    required this.description,
    required this.ingredientsRequest,
    required this.stepsRequest,
    required this.recipeImages,
    required this.servingCount,
    required this.prepTime,
    required this.cookTime,
  });

  Map<String, dynamic> toJson() {
    return {
      "recipeTitle": recipeTitle,
      "recipeLanguage": recipeLanguage,
      "category": category,
      "description": description,
      "ingredients": ingredientsRequest.map((e) => e.toJson()).toList(),
      "steps": stepsRequest.map((e) => e.toJson()).toList(),
      "recipeImages": recipeImages,
      "servingCount": servingCount,
      "prepTime": prepTime,
      "cookTime": cookTime,
    };
  }
}

class IngredientRequest {
  final int order;
  final String name;

  IngredientRequest({required this.order, required this.name});

  Map<String, dynamic> toJson() {
    return {
      'order': order,
      'name': name,
    };
  }
}

class InstructionRequest {
  final int order;
  final String description;

  InstructionRequest({required this.order, required this.description});

  Map<String, dynamic> toJson() {
    return {
      'order': order,
      'description': description,
    };
  }
}

extension IngredientMapper on Ingredient {
  IngredientRequest toRequest() {
    return IngredientRequest(order: order, name: name);
  }
}

extension InstructionMapper on Instruction {
  InstructionRequest toRequest() {
    return InstructionRequest(order: order, description: description);
  }
}