import 'package:dishdiscover/presentation/bookmark/bookmarkScreen.dart';
import 'package:dishdiscover/presentation/explore/exploreScreen.dart';
import 'package:dishdiscover/presentation/home/homeScreen.dart';
import 'package:dishdiscover/presentation/list/listScreen.dart';
import 'package:dishdiscover/presentation/planner/plannerScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavController extends GetxController {
  RxInt selectedIndex = 0.obs;
  var bottomNavScreens = <Widget>[].obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  void loadBottomNavScreens() {
    bottomNavScreens.assignAll([
      HomeScreen(),
      ExploreScreen(),
      BookmarkScreen(),
      PlannerScreen(),
      ListScreen()
    ]);
  }

  @override
  void onInit() {
    loadBottomNavScreens();
    super.onInit();
  }
}
