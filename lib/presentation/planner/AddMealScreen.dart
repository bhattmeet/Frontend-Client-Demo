import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../explore/exploreController.dart';
import 'plannerController.dart';

class AddMealScreen extends StatelessWidget {
  final String day;
  final PlannerController controller = Get.put(PlannerController());

  AddMealScreen({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Meal for $day',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF6B35),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Meal Type Selection
              const Text(
                'Meal Type',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildMealTypeChip('Breakfast', Icons.breakfast_dining),
                  _buildMealTypeChip('Lunch', Icons.lunch_dining),
                  _buildMealTypeChip('Dinner', Icons.dinner_dining),
                  _buildMealTypeChip('Snack', Icons.cookie),
                ],
              ),
              const SizedBox(height: 24),

              // Recipe Search
              const Text(
                'Search Recipe',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search for recipes...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                onChanged: (value) {
                  controller.updateSearchQuery(value);
                },
              ),
              const SizedBox(height: 24),

              // Recipe List
              const Text(
                'Suggested Recipes',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Obx(() => ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.suggestedRecipes.length,
                itemBuilder: (context, index) {
                  final recipe = controller.suggestedRecipes[index];
                  return _buildRecipeCard(recipe);
                },
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealTypeChip(String type, IconData icon) {
    return Obx(() {
      final isSelected = controller.selectedMealType.value == type;
      return FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : const Color(0xFFFF6B35),
            ),
            const SizedBox(width: 4),
            Text(type),
          ],
        ),
        selected: isSelected,
        onSelected: (bool selected) {
          controller.updateSelectedMealType(type);
        },
        backgroundColor: Colors.grey[100],
        selectedColor: const Color(0xFFFF6B35),
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      );
    });
  }

  Widget _buildRecipeCard(PlannerRecipe recipe) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            recipe.imageUrl,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          recipe.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                Text(
                  '${recipe.cookingTime} mins',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(
                  Icons.star,
                  size: 16,
                  color: Color(0xFFFF6B35),
                ),
                const SizedBox(width: 4),
                Text(
                  recipe.rating.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: ElevatedButton(
          onPressed: () {
            final meal = Meal(
              id: recipe.id,
              name: recipe.name,
              type: controller.selectedMealType.value,
              cookingTime: recipe.cookingTime,
              calories: 350, // TODO: Add calories to Recipe model
            );
            controller.addMeal(day, meal);
            Get.back();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B35),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Add'),
        ),
      ),
    );
  }
} 