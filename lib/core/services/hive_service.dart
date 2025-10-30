import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import '../../data/adapters/category_adapter.dart';
import '../../data/models/responses/CategoryResponse.dart';
import 'package:hive/hive.dart';

class HiveService {
  static const String categoriesBox = 'categoriesBox'; // Fixed box name
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) {
      debugPrint("✅ HiveService already initialized");
      return;
    }

    try {
      debugPrint("🔄 Initializing HiveService...");
      final appDocumentDir = await getApplicationDocumentsDirectory();
      debugPrint("📁 App documents directory: ${appDocumentDir.path}");
      
      await Hive.initFlutter(appDocumentDir.path);
      debugPrint("✅ Hive initialized");
      
      // Register Adapter
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(CategoryAdapter());
        debugPrint("✅ CategoryAdapter registered");
      } else {
        debugPrint("ℹ️ CategoryAdapter already registered");
      }
      
      // Open the correct box name
      if (!Hive.isBoxOpen(categoriesBox)) {
        await Hive.openBox(categoriesBox);
        debugPrint("✅ Categories box opened");
      } else {
        debugPrint("ℹ️ Categories box already open");
      }

      _initialized = true;
      debugPrint("✅ HiveService initialization complete");
    } catch (e, stackTrace) {
      debugPrint("❌ Error initializing HiveService: $e");
      debugPrint("📚 Stack trace: $stackTrace");
      rethrow;
    }
  }

  // Categories Methods
  static Future<void> saveCategories(List<CategoryResponse> categories) async {
    final box = Hive.box(categoriesBox);
    // Save as List<Map<String, dynamic>>
    debugPrint("💾 Saving ${categories.length} categories...");
    await box.put('categories', categories.map((c) => c.toJson()).toList());
    debugPrint("✅ Categories saved successfully");
  }

  static List<CategoryResponse>? getCategories() {
    final box = Hive.box(categoriesBox);
    final rawList = box.get('categories');
    if (rawList == null) return null;
    debugPrint("✅ Categories get successfully");
    // Deserialize each item to CategoryResponse
    return (rawList as List)
        .map((item) => CategoryResponse.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  // Export Methods
  static Future<String> exportToJson() async {
    try {
      final Map<String, dynamic> exportData = {};
      
      // Export categories
      final categories = getCategories();
      if (categories != null) {
        exportData['categories'] = categories.map((category) => {
          'id': category.id,
          'name': category.name,
          'description': category.description,
          'isActive': category.isActive,
          'order': category.order,
          'createdAt': category.createdAt,
          'updatedAt': category.updatedAt,
          'icon': category.icon,
        }).toList();
      }

      // Convert to JSON string
      final jsonString = jsonEncode(exportData);
      
      // Get the documents directory
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/hive_export_${DateTime.now().millisecondsSinceEpoch}.json');
      
      // Write to file
      await file.writeAsString(jsonString);
      
      return file.path;
    } catch (e) {
      throw Exception('Failed to export data: $e');
    }
  }

  // Import Methods
  static Future<void> importFromJson(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        throw Exception('File does not exist');
      }

      final jsonString = await file.readAsString();
      final Map<String, dynamic> importData = jsonDecode(jsonString);

      // Import categories
      if (importData.containsKey('categories')) {
        final List<dynamic> categoriesData = importData['categories'];
        final List<CategoryResponse> categories = categoriesData.map((data) => CategoryResponse(
          id: data['id'] ?? '',
          name: data['name'] ?? '',
          description: data['description'] ?? '',
          isActive: data['isActive'] ?? true,
          order: data['order'] ?? 0,
          createdAt: data['createdAt'] ?? '',
          updatedAt: data['updatedAt'] ?? '',
          icon: data['icon'] ?? '',
        )).toList();

        await saveCategories(categories);
      }
    } catch (e) {
      throw Exception('Failed to import data: $e');
    }
  }

  // Clear All Data
  static Future<void> clearAllData() async {
    try {
      if (!_initialized) {
        debugPrint("⚠️ HiveService not initialized when clearing data");
        return;
      }
      debugPrint("🗑️ Clearing all Hive data...");
      
      if (Hive.isBoxOpen(categoriesBox)) {
        await Hive.box(categoriesBox).clear();
      }
      await Hive.deleteBoxFromDisk(categoriesBox);
      debugPrint("✅ Hive data cleared successfully");
    } catch (e, stackTrace) {
      debugPrint("❌ Error clearing Hive data: $e");
      debugPrint("📚 Stack trace: $stackTrace");
      rethrow;
    }
  }

  // Close boxes
  static Future<void> closeBoxes() async {
    try {
      if (Hive.isBoxOpen(categoriesBox)) {
        await Hive.box(categoriesBox).close();
      }
      _initialized = false;
      debugPrint("✅ Hive boxes closed successfully");
    } catch (e) {
      debugPrint("❌ Error closing Hive boxes: $e");
    }
  }
}