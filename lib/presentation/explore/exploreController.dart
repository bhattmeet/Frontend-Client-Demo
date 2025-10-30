import 'package:dishdiscover/domain/useCases/home/HomeUseCase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/services/hive_service.dart';
import '../../core/utils/utils.dart';
import '../../data/models/responses/CategoryResponse.dart';

class ExploreController extends GetxController {
  // Observable variables
  final recipes = <Recipe>[].obs;
  final selectedCategory = 'All'.obs;
  final searchQuery = ''.obs;
  final isLoading = false.obs;
  final filteredRecipes = <Recipe>[].obs;
  final RxList<CategoryResponse> categories = <CategoryResponse>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadRecipes();
    loadCategories();
  }

  // Load recipes from API or local storage
  Future<void> loadRecipes() async {
    try {
      isLoading.value = true;
      // TODO: Implement API call to fetch recipes
      // For now, using dummy data
      recipes.value = [
        Recipe(
          id: '1',
          name: 'Oatmeal with Fruits',
          imageUrl:
              'https://img.freepik.com/free-photo/oatmeal-porridge-with-raspberries-blueberries-almonds-bowl-wooden-table_123827-32361.jpg?semt=ais_hybrid&w=740',
          cookingTime: 15,
          rating: 4.5,
          category: 'Breakfast',
        ),
        Recipe(
          id: '2',
          name: 'Grilled Chicken Salad',
          imageUrl:
              'https://img.freepik.com/free-photo/oatmeal-porridge-with-raspberries-blueberries-almonds-bowl-wooden-table_123827-32361.jpg?semt=ais_hybrid&w=740',
          cookingTime: 25,
          rating: 4.8,
          category: 'Lunch',
        ),
        Recipe(
          id: '3',
          name: 'Chocolate Cake',
          imageUrl:
              'https://img.freepik.com/free-photo/oatmeal-porridge-with-raspberries-blueberries-almonds-bowl-wooden-table_123827-32361.jpg?semt=ais_hybrid&w=740',
          cookingTime: 60,
          rating: 4.9,
          category: 'Desserts',
        ),
      ];
      filterRecipes();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load recipes',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadCategories() async {
    try {
      isLoading.value = true;

      // Try to get categories from local storage first
      final savedCategories = HiveService.getCategories();

      if (savedCategories != null && savedCategories.isNotEmpty) {
        final savedSortedCategories = (savedCategories)
          ..sort((a, b) => a.order.compareTo(b.order));
        categories.value = [
          CategoryResponse(
            id: '0',
            name: 'All',
            order: 0,
            description: '',
            isActive: true,
            createdAt: '',
            updatedAt: '',
            icon: ''
          ),
          ...savedSortedCategories
        ];
      } else {
        categories.value = [];
        // If no local data, fetch from API
        // await fetchCategories();
      }
    } catch (e, stackTrace) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showErrorSnackBar('Failed to load categories: ${e.toString()}');
      });
    } finally {
      isLoading.value = false;
    }
  }

  // Filter recipes based on category and search query
  void filterRecipes() {
    if (selectedCategory.value == 'All' && searchQuery.value.isEmpty) {
      filteredRecipes.value = recipes;
    } else {
      filteredRecipes.value = recipes.where((recipe) {
        final matchesCategory = selectedCategory.value == 'All' ||
            recipe.category == selectedCategory.value;
        final matchesSearch = searchQuery.value.isEmpty ||
            recipe.name.toLowerCase().contains(searchQuery.value.toLowerCase());
        return matchesCategory && matchesSearch;
      }).toList();
    }
  }

  // Update selected category
  void updateSelectedCategory(String category) {
    selectedCategory.value = category;
    filterRecipes();
  }

  // Update search query
  void updateSearchQuery(String query) {
    searchQuery.value = query;
    filterRecipes();
  }
}

// Recipe model
class Recipe {
  final String id;
  final String name;
  final String imageUrl;
  final int cookingTime;
  final double rating;
  final String category;

  Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.cookingTime,
    required this.rating,
    required this.category,
  });
}
