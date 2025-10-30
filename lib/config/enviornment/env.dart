import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// http:10.0.2.2:5000  // For Android Emulator
// http:127.0.0.1:5000  // For iOS & Web
// 192.168.1.9 // For External device on home wifi
// 192.168.1.18 // For External device on OFC wifi

class Env {
  static String apiUrl = "https://dish-discover-api.example.app";
  // {
  //   if (Platform.isAndroid) {
  //     debugPrint("isAndroid");
  //     return dotenv.env['API_URL_ANDROID'] ?? "http://10.0.2.2:5001";
  //   } else if (Platform.isIOS) {
  //     debugPrint("isIOS");
  //     return dotenv.env['API_URL_IOS'] ?? "http://127.0.0.1:5001";
  //   } else {
  //     debugPrint("other");
  //     return dotenv.env['API_URL_WEB'] ?? "http://localhost:5001";
  //   }
  // }
}