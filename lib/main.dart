import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../application/AppBindings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'application/AppPages.dart';
import 'config/values/themes.dart';
import 'core/utils/storageService.dart';
import 'core/services/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load env variables before anything else
  await dotenv.load(fileName: "assets/.env");

  // Initialize StorageService before GetMaterialApp
  await Get.putAsync<StorageService>(() async => await StorageService().init());

  // Initialize Hive
  await HiveService.init();

  // await HiveService.clearAllData();

  runApp(GetMaterialApp(
      initialBinding: AppBindings(),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.SPLASH,
      getPages: AppPages.routes)
  );
}
