import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'settingsController.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SettingsController>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionCard(
              title: "Appearance",
              icon: Icons.palette_outlined,
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.brightness_6_outlined,
                    title: "Theme",
                    subtitle: "Choose your preferred theme",
                    onTap: () => _showThemeDialog(context, controller),
                    theme: theme,
                  ),
                  Obx(() => _buildSwitchTile(
                    icon: Icons.dark_mode_outlined,
                    title: "Dark Mode",
                    subtitle: "Enable dark mode",
                    value: controller.isDarkMode.value,
                    onChanged: controller.toggleDarkMode,
                    theme: theme,
                  )),
                ],
              ),
              theme: theme,
            ),
            const SizedBox(height: 20),
            _buildSectionCard(
              title: "Notifications",
              icon: Icons.notifications_outlined,
              child: Column(
                children: [
                  Obx(() => _buildSwitchTile(
                    icon: Icons.notifications_active_outlined,
                    title: "Push Notifications",
                    subtitle: "Receive notifications about new recipes",
                    value: controller.pushNotifications.value,
                    onChanged: controller.togglePushNotifications,
                    theme: theme,
                  )),
                  Obx(() => _buildSwitchTile(
                    icon: Icons.email_outlined,
                    title: "Email Notifications",
                    subtitle: "Receive email updates",
                    value: controller.emailNotifications.value,
                    onChanged: controller.toggleEmailNotifications,
                    theme: theme,
                  )),
                ],
              ),
              theme: theme,
            ),
            const SizedBox(height: 20),
            _buildSectionCard(
              title: "Privacy",
              icon: Icons.lock_outline,
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.visibility_outlined,
                    title: "Profile Visibility",
                    subtitle: "Control who can see your profile",
                    onTap: () {
                      // Show profile visibility options
                    },
                    theme: theme,
                  ),
                  _buildSettingTile(
                    icon: Icons.share_outlined,
                    title: "Share Settings",
                    subtitle: "Manage your sharing preferences",
                    onTap: () {
                      // Show sharing options
                    },
                    theme: theme,
                  ),
                ],
              ),
              theme: theme,
            ),
            const SizedBox(height: 20),
            _buildSectionCard(
              title: "About",
              icon: Icons.info_outline,
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.description_outlined,
                    title: "Terms of Service",
                    subtitle: "Read our terms of service",
                    onTap: () {
                      // Show terms of service
                    },
                    theme: theme,
                  ),
                  _buildSettingTile(
                    icon: Icons.privacy_tip_outlined,
                    title: "Privacy Policy",
                    subtitle: "Read our privacy policy",
                    onTap: () {
                      // Show privacy policy
                    },
                    theme: theme,
                  ),
                  _buildSettingTile(
                    icon: Icons.help_outline,
                    title: "Help & Support",
                    subtitle: "Get help with the app",
                    onTap: () {
                      // Show help & support
                    },
                    theme: theme,
                  ),
                ],
              ),
              theme: theme,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
    required ThemeData theme,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: Colors.orange, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required ThemeData theme,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.brightness == Brightness.dark
                    ? Colors.grey[800]
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: theme.textTheme.bodyLarge?.color?.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: theme.textTheme.bodyLarge?.color?.withOpacity(0.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required ThemeData theme,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark
                  ? Colors.grey[800]
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.textTheme.bodyLarge?.color?.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.orange,
          ),
        ],
      ),
    );
  }

  IconData _getThemeIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  void _showThemeDialog(BuildContext context, SettingsController controller) {
    final theme = Theme.of(context);
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Choose Theme',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: theme.textTheme.bodyLarge?.color,
              ),
            ),
            const SizedBox(height: 20),
            Obx(() => Column(
              children: [
                _buildThemeOption(
                  icon: Icons.light_mode,
                  title: 'Light',
                  subtitle: 'Always use light theme',
                  isSelected: controller.currentThemeMode.value == ThemeMode.light,
                  onTap: () {
                    controller.setThemeMode(ThemeMode.light);
                    Get.back();
                  },
                  theme: theme,
                ),
                _buildThemeOption(
                  icon: Icons.dark_mode,
                  title: 'Dark',
                  subtitle: 'Always use dark theme',
                  isSelected: controller.currentThemeMode.value == ThemeMode.dark,
                  onTap: () {
                    controller.setThemeMode(ThemeMode.dark);
                    Get.back();
                  },
                  theme: theme,
                ),
                _buildThemeOption(
                  icon: Icons.brightness_auto,
                  title: 'System',
                  subtitle: 'Follow system settings',
                  isSelected: controller.currentThemeMode.value == ThemeMode.system,
                  onTap: () {
                    controller.setThemeMode(ThemeMode.system);
                    Get.back();
                  },
                  theme: theme,
                ),
              ],
            )),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
    required ThemeData theme,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.transparent,
            width: 2,
          ),
          color: isSelected
              ? Colors.orange.withOpacity(0.1)
              : Colors.transparent,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.orange : theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.orange : theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: theme.textTheme.bodyLarge?.color?.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Colors.orange,
              ),
          ],
        ),
      ),
    );
  }
} 