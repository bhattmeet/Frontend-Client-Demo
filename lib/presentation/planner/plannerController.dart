import 'package:get/get.dart';
import '../explore/exploreController.dart';

class PlannerController extends GetxController {
  // Observable variables
  final mealPlan = <DayPlan>[].obs;
  final selectedDate = DateTime.now().obs;
  final selectedMealType = 'Breakfast'.obs;
  final isLoading = false.obs;
  final searchQuery = ''.obs;
  final suggestedRecipes = <PlannerRecipe>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadMealPlan();
    loadSuggestedRecipes();
  }

  // Load meal plan for the current week
  Future<void> loadMealPlan() async {
    try {
      isLoading.value = true;
      // TODO: Implement loading meal plan from local storage
      // For now, using dummy data
      mealPlan.value = [
        DayPlan(
          day: 'Monday',
          meals: [
            Meal(
              id: '1',
              name: 'Oatmeal with Fruits',
              type: 'Breakfast',
              cookingTime: 15,
              calories: 350,
            ),
          ],
        ),
        DayPlan(
          day: 'Tuesday',
          meals: [
            Meal(
              id: '2',
              name: 'Grilled Chicken Salad',
              type: 'Lunch',
              cookingTime: 25,
              calories: 450,
            ),
          ],
        ),
        // Add more days as needed
      ];
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load meal plan',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Load suggested recipes based on meal type and search query
  Future<void> loadSuggestedRecipes() async {
    try {
      // TODO: Implement API call to fetch suggested recipes
      // For now, using dummy data
      suggestedRecipes.value = [
        PlannerRecipe(
          id: '1',
          name: 'Oatmeal with Fruits',
          imageUrl: 'https://img.freepik.com/free-photo/oatmeal-porridge-with-raspberries-blueberries-almonds-bowl-wooden-table_123827-32361.jpg?semt=ais_hybrid&w=740',
          cookingTime: 15,
          rating: 4.5,
        ),
        PlannerRecipe(
          id: '2',
          name: 'Grilled Chicken Salad',
          imageUrl: 'https://img.freepik.com/free-photo/oatmeal-porridge-with-raspberries-blueberries-almonds-bowl-wooden-table_123827-32361.jpg?semt=ais_hybrid&w=740',
          cookingTime: 25,
          rating: 4.8,
        ),
        // Add more recipes as needed
      ];
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load suggested recipes',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Add meal to a specific day
  Future<void> addMeal(String day, Meal meal) async {
    try {
      final dayPlanIndex = mealPlan.indexWhere((plan) => plan.day == day);
      if (dayPlanIndex != -1) {
        final updatedDayPlan = DayPlan(
          day: day,
          meals: [...mealPlan[dayPlanIndex].meals, meal],
        );
        mealPlan[dayPlanIndex] = updatedDayPlan;
      } else {
        mealPlan.add(DayPlan(day: day, meals: [meal]));
      }
      mealPlan.refresh(); // Notify listeners of the change
      // TODO: Implement saving to local storage
      Get.snackbar(
        'Success',
        'Meal added to plan',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to add meal',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Remove meal from a specific day
  Future<void> removeMeal(String day, String mealId) async {
    try {
      final dayPlanIndex = mealPlan.indexWhere((plan) => plan.day == day);
      if (dayPlanIndex != -1) {
        final updatedMeals = mealPlan[dayPlanIndex].meals
            .where((meal) => meal.id != mealId)
            .toList();
        mealPlan[dayPlanIndex] = DayPlan(
          day: day,
          meals: updatedMeals,
        );
      }
      mealPlan.refresh(); // Notify listeners of the change
      // TODO: Implement removing from local storage
      Get.snackbar(
        'Success',
        'Meal removed from plan',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to remove meal',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Update selected date
  void updateSelectedDate(DateTime date) {
    selectedDate.value = date;
    loadMealPlan(); // Reload meal plan for the new date
  }

  // Update selected meal type
  void updateSelectedMealType(String type) {
    selectedMealType.value = type;
    loadSuggestedRecipes(); // Reload suggested recipes for the new type
  }

  // Update search query
  void updateSearchQuery(String query) {
    searchQuery.value = query;
    loadSuggestedRecipes(); // Reload suggested recipes based on search
  }

  // Get week start date
  DateTime getWeekStart() {
    final now = selectedDate.value;
    return now.subtract(Duration(days: now.weekday - 1));
  }

  // Get week end date
  DateTime getWeekEnd() {
    return getWeekStart().add(const Duration(days: 6));
  }

  // Get formatted week range
  String getFormattedWeekRange() {
    final start = getWeekStart();
    final end = getWeekEnd();
    return '${_formatDate(start)} - ${_formatDate(end)}';
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  List<Meal> getMealsForDay(String day) {
    final dayPlan = mealPlan.firstWhere(
      (plan) => plan.day == day,
      orElse: () => DayPlan(day: day, meals: []),
    );
    return dayPlan.meals;
  }
}

// Models
class DayPlan {
  final String day;
  final List<Meal> meals;

  DayPlan({
    required this.day,
    required this.meals,
  });
}

class Meal {
  final String id;
  final String name;
  final String type;
  final int cookingTime;
  final int calories;

  Meal({
    required this.id,
    required this.name,
    required this.type,
    required this.cookingTime,
    required this.calories,
  });
}

class PlannerRecipe {
  final String id;
  final String name;
  final String imageUrl;
  final int cookingTime;
  final double rating;

  PlannerRecipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.cookingTime,
    required this.rating,
  });
} 