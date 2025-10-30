import 'dart:convert';
import 'dart:typed_data';
import 'package:dishdiscover/config/values/colors.dart';
import 'package:dishdiscover/core/utils/utils.dart';
import 'package:dishdiscover/data/models/responses/RecipeResponse.dart';
import 'package:dishdiscover/presentation/bottomNav/bottomNavScreen.dart';
import 'package:dishdiscover/presentation/home/homeController.dart';
import 'package:dishdiscover/presentation/widgets/AutoImageSlider.dart';
import 'package:dishdiscover/presentation/widgets/menuDrawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/values/strings.dart';
import '../../config/values/values.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.put(HomeController(homeUseCase: Get.find()));
    final ScrollController scrollController = ScrollController();
    final FocusNode searchFocusNode = FocusNode();

    return GestureDetector(
      onTap: () {
        // Dismiss keyboard when tapping outside
        FocusScope.of(context).unfocus();
      },
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          _buildSliverAppBar(scrollController),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSearchBar(theme, searchFocusNode, context),
                  const SizedBox(height: 24),
                  _buildQuickStats(),
                  const SizedBox(height: 24),
                  _buildCategorySection(controller),
                  const SizedBox(height: 24),
                  _buildRecommendedSection(controller),
                  const SizedBox(height: 100), // Bottom padding for FAB
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(ScrollController scrollController) {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      leading: Builder(
        builder: (context) => Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu_rounded, color: Colors.black87),
          ),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_outlined,
                    color: Colors.black87),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
      flexibleSpace: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double top = constraints.biggest.height;
          final bool isCollapsed =
              top <= kToolbarHeight + MediaQuery.of(context).padding.top + 20;

          return FlexibleSpaceBar(
            titlePadding: EdgeInsets.only(
              left: isCollapsed ? 60 : 20,
              // Move right when collapsed (next to menu)
              bottom: isCollapsed ? 6 : 0, // Move down when expanded
            ),
            title: AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: isCollapsed ? 0.8 : 1.0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // if (!isCollapsed) // Only show "Good Morning" when expanded
                  Text(
                    "Good Morning! 👋",
                    style: TextStyle(
                      fontSize: isCollapsed ? 14 : 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    "Discover Recipes",
                    style: TextStyle(
                      fontSize: isCollapsed ? 18 : 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white, Colors.white],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar(
      ThemeData theme, FocusNode focusNode, BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 2),
            blurRadius: 10,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: TextField(
          focusNode: focusNode,
          decoration: InputDecoration(
            hintText: "Search delicious recipes...",
            contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            prefixIcon: Container(
              padding: const EdgeInsets.all(12.0),
              child: const Icon(Icons.search, color: Colors.grey),
            ),
            suffixIcon: Container(
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: const Color(0xFFFF6B35),
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: IconButton(
                onPressed: () => _showFilterBottomSheet(context),
                icon: const Icon(Icons.filter_list, color: Colors.white),
              ),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Today's Special",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Italian Pasta",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "25 min • Easy",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.restaurant_menu,
              color: Colors.white,
              size: 40,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(HomeController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Categories",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_forward_ios, size: 16),
              label: const Text("See All"),
              style: TextButton.styleFrom(
                foregroundColor: Colors.orange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(40),
                child: CircularProgressIndicator(color: Colors.orange),
              ),
            );
          } else if (controller.categories.isEmpty) {
            return const SizedBox();
          } else {
            return Container(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                itemCount: controller.categories.length > 5
                    ? 5
                    : controller.categories.length, // Show only 5 categories
                itemBuilder: (context, index) {
                  var category = controller.categories[index];
                  final colors = [
                    [const Color(0xFFFF6B35), const Color(0xFFFF8E53)],
                    [const Color(0xFF4CAF50), const Color(0xFF66BB6A)],
                    [const Color(0xFF2196F3), const Color(0xFF42A5F5)],
                    [const Color(0xFF9C27B0), const Color(0xFFBA68C8)],
                    [const Color(0xFFE91E63), const Color(0xFFF06292)],
                  ];
                  final colorPair = colors[index % colors.length];

                  return Container(
                    width: 110,
                    margin: const EdgeInsets.only(right: 16),
                    child: InkWell(
                      onTap: () {
                        // Handle category selection
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: colorPair,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: colorPair[0].withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: _buildCategoryIcon(category.icon),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                category.name,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }
        }),
      ],
    );
  }

  Widget _buildCategoryIcon(String base64Icon) {
    if (base64Icon.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(15),
        ),
        child: const Icon(
          Icons.restaurant_menu,
          color: Colors.white,
          size: 24,
        ),
      );
    }

    try {
      // Remove data:image/... prefix if present
      String cleanBase64 = base64Icon;
      if (base64Icon.contains(',')) {
        cleanBase64 = base64Icon.split(',').last;
      }

      Uint8List bytes = base64Decode(cleanBase64);
      return Image.memory(
        bytes,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.restaurant_menu,
              color: Colors.white,
              size: 24,
            ),
          );
        },
      );
    } catch (e) {
      // If base64 decoding fails, show default icon
      return Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(15),
        ),
        child: const Icon(
          Icons.restaurant_menu,
          color: Colors.white,
          size: 24,
        ),
      );
    }
  }

  void _showFilterBottomSheet(BuildContext context) {
    final controller = Get.find<HomeController>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Filter Recipes",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () => controller.clearAllFilters(),
                    child: const Text(
                      "Clear All",
                      style: TextStyle(
                        color: Colors.orange,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Categories
                    const Text(
                      "Categories",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Obx(() => Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: controller.categories.map((category) {
                            return FilterChip(
                              label: Text(category.name),
                              selected: controller.selectedCategories
                                  .contains(category.name),
                              onSelected: (selected) =>
                                  controller.toggleCategory(category.name),
                              selectedColor: Colors.orange.withOpacity(0.2),
                              checkmarkColor: Colors.orange,
                              labelStyle: TextStyle(
                                color: controller.selectedCategories
                                        .contains(category.name)
                                    ? Colors.orange
                                    : Colors.black87,
                              ),
                              backgroundColor: Colors.grey[100],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: controller.selectedCategories
                                          .contains(category.name)
                                      ? Colors.orange
                                      : Colors.grey[300]!,
                                ),
                              ),
                            );
                          }).toList(),
                        )),
                    const SizedBox(height: 24),

                    // Cooking Time
                    const Text(
                      "Cooking Time",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Obx(() => Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            "Under 15 min",
                            "15-30 min",
                            "30-60 min",
                            "60+ min",
                          ].map((timeRange) {
                            return FilterChip(
                              label: Text(timeRange),
                              selected: controller.selectedTimeRanges
                                  .contains(timeRange),
                              onSelected: (selected) =>
                                  controller.toggleTimeRange(timeRange),
                              selectedColor: Colors.orange.withOpacity(0.2),
                              checkmarkColor: Colors.orange,
                              labelStyle: TextStyle(
                                color: controller.selectedTimeRanges
                                        .contains(timeRange)
                                    ? Colors.orange
                                    : Colors.black87,
                              ),
                              backgroundColor: Colors.grey[100],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: controller.selectedTimeRanges
                                          .contains(timeRange)
                                      ? Colors.orange
                                      : Colors.grey[300]!,
                                ),
                              ),
                            );
                          }).toList(),
                        )),
                    const SizedBox(height: 24),

                    // Difficulty Level
                    const Text(
                      "Difficulty Level",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Obx(() => Row(
                          children: [
                            "Easy",
                            "Medium",
                            "Hard",
                          ].map((level) {
                            return Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: FilterChip(
                                  label: Text(level),
                                  selected: controller.selectedDifficultyLevels
                                      .contains(level),
                                  onSelected: (selected) =>
                                      controller.toggleDifficultyLevel(level),
                                  selectedColor: Colors.orange.withOpacity(0.2),
                                  checkmarkColor: Colors.orange,
                                  labelStyle: TextStyle(
                                    color: controller.selectedDifficultyLevels
                                            .contains(level)
                                        ? Colors.orange
                                        : Colors.black87,
                                  ),
                                  backgroundColor: Colors.grey[100],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    side: BorderSide(
                                      color: controller.selectedDifficultyLevels
                                              .contains(level)
                                          ? Colors.orange
                                          : Colors.grey[300]!,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        )),
                    const SizedBox(height: 24),

                    // Dietary Preferences
                    const Text(
                      "Dietary Preferences",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Obx(() => Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            "Vegetarian",
                            "Vegan",
                            "Gluten-Free",
                            "Dairy-Free",
                            "Keto",
                            "Low-Carb",
                          ].map((preference) {
                            return FilterChip(
                              label: Text(preference),
                              selected: controller.selectedDietaryPreferences
                                  .contains(preference),
                              onSelected: (selected) => controller
                                  .toggleDietaryPreference(preference),
                              selectedColor: Colors.orange.withOpacity(0.2),
                              checkmarkColor: Colors.orange,
                              labelStyle: TextStyle(
                                color: controller.selectedDietaryPreferences
                                        .contains(preference)
                                    ? Colors.orange
                                    : Colors.black87,
                              ),
                              backgroundColor: Colors.grey[100],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: controller.selectedDietaryPreferences
                                          .contains(preference)
                                      ? Colors.orange
                                      : Colors.grey[300]!,
                                ),
                              ),
                            );
                          }).toList(),
                        )),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            // Apply Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Apply filters and update recipe list
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    "Apply Filters",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendedSection(HomeController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Recommended for You",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_forward_ios, size: 16),
              label: const Text("See All"),
              style: TextButton.styleFrom(
                foregroundColor: Colors.orange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Obx(() => Column(
            children: controller.recommendedRecipes
                .map((recipe) => _buildRecipeCard(recipe, controller))
                .toList())),
      ],
    );
  }

  Widget _buildRecipeCard(RecipeResponse recipe, HomeController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.grey[300]!, Colors.grey[100]!],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: AutoImageSlider(images: recipe.recipeImages),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: Icon(
                        true
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                        color: true
                            ? Colors.orange
                            : Colors.grey[600],
                        size: 22,
                      ),
                      onPressed: () {
                        controller.toggleFavourite(recipe.id);
                      },
                    ),
                  ),
                ),
                Positioned(
                  bottom: 16,
                  left: 16,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          //Difficulty level
                          recipe.difficultyLevel,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.recipeTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time,
                              size: 14,
                              color: Colors.orange[700],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              recipe.cookTime,
                              style: TextStyle(
                                color: Colors.orange[700],
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.restaurant,
                              size: 14,
                              color: Colors.green[700],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "Italian",
                              style: TextStyle(
                                color: Colors.green[700],
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
