import 'package:dishdiscover/presentation/splash/splashController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../config/values/assets.dart';
import '../../config/values/values.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Access color from the current theme
    final theme = Theme.of(context);
    final splashController = Get.put(SplashController());

    return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // SvgPicture.asset(
                //   DrawablesAsset.appLogo,
                //   width: 180,
                //   height: 180,
                // ),
                Image(
                    width: 180,
                    height: 180,
                    image: AssetImage(DrawablesAsset.appLogo)
                ),
                SizedBox(height: AppMargin.m12),
                Text(
                  "Dish Discover",
                  style: theme.textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
        )
    );
  }
}
