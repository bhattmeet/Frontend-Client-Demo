import 'dart:io';
import 'package:dishdiscover/config/values/values.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/services/hive_service.dart';
import '../profile/profileController.dart';
import '../../application/AppPages.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.put(ProfileController(profileUseCase: Get.find()));
    final theme = Theme.of(context);

    return Drawer(
      elevation: 16.0,
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Column(
          children: [
            // Profile Section with Gradient Background
            GestureDetector(
              onTap: () {
                Get.back();
                Get.toNamed(AppPages.PROFILE);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Profile Image with Camera Icon
                        Stack(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 4,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Obx(() => CircleAvatar(
                                backgroundColor: Colors.white,
                                backgroundImage: profileController.userImageUrl.value.isNotEmpty
                                    ? FileImage(File(profileController.userImageUrl.value))
                                    : null,
                                child: profileController.userImageUrl.value.isEmpty
                                    ? Icon(
                                  Icons.person,
                                  size: 40,
                                  color: Colors.orange[700],
                                )
                                    : null,
                              )),
                            ),
                          ],
                        ),
                        const SizedBox(width: 26),
                        Column(
                          children: [
                            // User Info
                            Obx(() => Text(
                              profileController.userName.value,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            )),
                            const SizedBox(height: 4),
                            Obx(() => Text(
                              profileController.userExperience.value,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                              ),
                            )),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Quick Stats Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildQuickStat(
                          icon: Icons.restaurant_menu_outlined,
                          value: profileController.recipesCreated.value.toString(),
                          label: "Recipes",
                        ),
                        _buildQuickStat(
                          icon: Icons.favorite_border_outlined,
                          value: profileController.favoriteRecipes.value.toString(),
                          label: "Favorites",
                        ),
                        _buildQuickStat(
                          icon: Icons.people_outline,
                          value: profileController.followersCount.value.toString(),
                          label: "Followers",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildMenuItem(
                    icon: Icons.home_outlined,
                    title: "Home",
                    onTap: () {
                      Get.back();
                      Get.offAllNamed(AppPages.HOME);
                    },
                    theme: theme,
                  ),
                  _buildMenuItem(
                    icon: Icons.explore_outlined,
                    title: "Explore",
                    onTap: () {
                      Get.back();
                      Get.offAllNamed(AppPages.HOME);
                    },
                    theme: theme,
                  ),
                  _buildMenuItem(
                    icon: Icons.bookmark_border_outlined,
                    title: "Bookmarks",
                    onTap: () {
                      Get.back();
                      Get.offAllNamed(AppPages.HOME);
                    },
                    theme: theme,
                  ),
                  _buildMenuItem(
                    icon: Icons.calendar_today_outlined,
                    title: "Meal Planner",
                    onTap: () {
                      Get.back();
                      Get.offAllNamed(AppPages.HOME);
                    },
                    theme: theme,
                  ),
                  const Divider(height: 32),
                  _buildMenuItem(
                    icon: Icons.settings_outlined,
                    title: "Settings",
                    onTap: () {
                      Get.back();
                      Get.toNamed(AppPages.SETTINGS);
                    },
                    theme: theme,
                  ),
                  _buildMenuItem(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy',
                    onTap: () {},
                    theme: theme,
                  ),
                  _buildMenuItem(
                    icon: Icons.help_outline,
                    title: "Help & Support",
                    onTap: () {
                      Get.back();
                      // Navigate to help
                    },
                    theme: theme,
                  ),
                  _buildMenuItem(
                    icon: Icons.info_outline,
                    title: "About",
                    onTap: () {
                      Get.back();
                      // Show about dialog
                    },
                    theme: theme,
                  ),
                  _buildMenuItem(
                    icon: Icons.import_export,
                    title: "Hive Export",
                    onTap: () {
                      Get.back();
                      try {
                        final exportPath = HiveService.exportToJson();
                        print('Data exported to: $exportPath');
                      } catch (e) {
                        print('Export failed: $e');
                      }
                    },
                    theme: theme,
                  ),
                  _buildMenuItem(
                    icon: Icons.logout,
                    title: 'Logout',
                    onTap: () {
                      Get.back();
                      // Handle logout logic
                      profileController.logout();
                    },
                    theme: theme,
                    isDestructive: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStat({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required ThemeData theme,
    bool isDestructive = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(
          icon,
          size: FontSize.s20,
          color: isDestructive ? Colors.red : Colors.orange[700],
        ),
        title: Text(
          title,
          style: TextStyle(
            color:
                isDestructive ? Colors.red : theme.textTheme.titleMedium?.color,
            fontSize: FontSize.s16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right,
          size: FontSize.s20,
          color: isDestructive ? Colors.red : Colors.black,
        ),
        onTap: onTap,
      ),
    );
  }
}
