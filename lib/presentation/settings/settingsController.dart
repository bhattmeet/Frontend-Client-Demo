import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsController extends GetxController {
  late SharedPreferences _prefs;
  
  // Theme settings
  final currentThemeMode = ThemeMode.system.obs;
  final isDarkMode = false.obs;
  
  // Notification settings
  final pushNotifications = true.obs;
  final emailNotifications = true.obs;
  
  @override
  void onInit() {
    super.onInit();
    _initPrefs();
  }

  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    _loadSettings();
  }
  
  void _loadSettings() {
    // Load theme settings
    final themeModeIndex = _prefs.getInt('themeMode') ?? ThemeMode.system.index;
    currentThemeMode.value = ThemeMode.values[themeModeIndex];
    isDarkMode.value = _prefs.getBool('isDarkMode') ?? false;
    
    // Load notification settings
    pushNotifications.value = _prefs.getBool('pushNotifications') ?? true;
    emailNotifications.value = _prefs.getBool('emailNotifications') ?? true;
    
    // Apply theme
    Get.changeThemeMode(currentThemeMode.value);
  }
  
  void setThemeMode(ThemeMode mode) {
    currentThemeMode.value = mode;
    _prefs.setInt('themeMode', mode.index);
    Get.changeThemeMode(mode);
    
    // Update dark mode flag
    switch (mode) {
      case ThemeMode.light:
        isDarkMode.value = false;
        break;
      case ThemeMode.dark:
        isDarkMode.value = true;
        break;
      case ThemeMode.system:
        isDarkMode.value = Get.isPlatformDarkMode;
        break;
    }
  }
  
  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    _prefs.setBool('isDarkMode', value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
  
  void togglePushNotifications(bool value) {
    pushNotifications.value = value;
    _prefs.setBool('pushNotifications', value);
  }
  
  void toggleEmailNotifications(bool value) {
    emailNotifications.value = value;
    _prefs.setBool('emailNotifications', value);
  }
} 