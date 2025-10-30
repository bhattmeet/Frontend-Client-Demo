class RecipeResponse {
  final String id;
  final String recipeTitle;
  final String recipeLanguage;
  final String category;
  final String description;
  final List<Ingredient> ingredients;
  final List<Instruction> steps;
  final List<String> recipeImages;
  final String servingCount;
  final String prepTime;
  final String cookTime;
  final String createdAt;
  final String updatedAt;

  RecipeResponse({
    required this.id,
    required this.recipeTitle,
    required this.recipeLanguage,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.recipeImages,
    required this.servingCount,
    required this.prepTime,
    required this.cookTime,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RecipeResponse.fromJson(Map<String, dynamic> json) {
    return RecipeResponse(
      id: json['_id']?.toString() ?? '',
      recipeTitle: json['recipeTitle']?.toString() ?? '',
      recipeLanguage: json['recipeLanguage']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      ingredients: (json['ingredients'] as List<dynamic>?)
          ?.map((x) => Ingredient.fromJson(x))
          .toList() ?? [],
      steps: (json['steps'] as List<dynamic>?)
          ?.map((x) => Instruction.fromJson(x))
          .toList() ?? [],
      recipeImages: (json['recipeImages'] as List<dynamic>?)
          ?.map((x) => x.toString())
          .toList() ??
          [],
      servingCount: json['servingCount']?.toString() ?? '',
      prepTime: json['prepTime']?.toString() ?? '',
      cookTime: json['cookTime']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
    );
  }
}

class Ingredient {
  final int order;
  final String name;

  Ingredient({
    required this.order,
    required this.name,
  });

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      order: json['order'] is int ? json['order'] : int.tryParse(json['order']?.toString() ?? '') ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order': order,
      'name': name,
    };
  }

  @override
  String toString() => '{order: $order, name: $name}';
}

class Instruction {
  final int order;
  final String description;

  Instruction({
    required this.order,
    required this.description,
  });

  factory Instruction.fromJson(Map<String, dynamic> json) {
    return Instruction(
      order: json['order'] is int ? json['order'] : int.tryParse(json['order']?.toString() ?? '') ?? 0,
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order': order,
      'description': description,
    };
  }

  @override
  String toString() => '{order: $order, description: $description}';
}

extension RecipeDifficultyExtension on RecipeResponse {
  String get difficultyLevel {
    final cookMinutes = _parseCookTimeInMinutes(cookTime);
    final ingredientCount = ingredients.length;

    if (cookMinutes <= 15 && ingredientCount <= 5) {
      return "Easy";
    } else if (cookMinutes <= 30 && ingredientCount <= 10) {
      return "Medium";
    } else {
      return "Hard";
    }
  }

  int _parseCookTimeInMinutes(String time) {
    final lower = time.toLowerCase();
    final regex = RegExp(r'(\d+)\s*(min|mins|minute|hr|hrs|hour|h)');
    final match = regex.firstMatch(lower);

    if (match != null) {
      final value = int.tryParse(match.group(1) ?? '') ?? 0;
      final unit = match.group(2);
      if (unit != null && unit.contains('h')) return value * 60;
      return value;
    }
    return 0;
  }
}