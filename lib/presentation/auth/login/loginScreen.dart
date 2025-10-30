import '../../../application/AppPages.dart';
import 'loginController.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/values/strings.dart';
import '../../../config/values/values.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loginController = Get.put(LoginController(loginUseCase: Get.find()));

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Form(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSize.s60),
            Padding(
                padding: const EdgeInsets.only(left: AppPadding.p20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Strings.welcome,
                      style: theme.textTheme.headlineMedium,
                    ),
                    Transform.translate(
                      offset: Offset(0, -14),
                      child: Text(
                        Strings.back,
                        style: theme.textTheme.headlineSmall,
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, -20),
                      child: Text(
                        Strings.signInQuote,
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  ],
                )),
            SizedBox(height: AppSize.s20),
            // EmailID TextField
            Padding(
              padding: const EdgeInsets.only(
                  left: AppPadding.p36, right: AppPadding.p36),
              child: TextFormField(
                controller: loginController.emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                cursorColor: theme.primaryColor,
                decoration: InputDecoration(
                    labelText: Strings.emailId,
                    labelStyle: theme.textTheme.labelLarge,
                    prefixIcon: const Icon(Icons.email_rounded),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: theme.dividerColor),
                        borderRadius:
                            BorderRadius.all(Radius.circular(AppSize.s10))),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: theme.dividerColor),
                        borderRadius:
                            BorderRadius.all(Radius.circular(AppSize.s10)))),
              ),
            ),
            const SizedBox(height: AppSize.s25),
            // Password TextField
            Padding(
              padding: const EdgeInsets.only(
                  left: AppPadding.p36, right: AppPadding.p36),
              child: Obx(
                () => TextFormField(
                  controller: loginController.passwordController,
                  obscureText: !loginController.isPasswordHidden.value,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  cursorColor: theme.colorScheme.primary,
                  decoration: InputDecoration(
                      labelText: Strings.password,
                      labelStyle: theme.textTheme.labelLarge,
                      prefixIcon: const Icon(Icons.password_rounded),
                      suffixIcon: IconButton(
                          icon: Icon(loginController.isPasswordHidden.value
                              ? Icons.visibility
                              : Icons.visibility_off),
                          onPressed: () {
                            loginController.togglePasswordVisibility();
                          }),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: theme.dividerColor),
                          borderRadius:
                              BorderRadius.all(Radius.circular(AppSize.s10))),
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: theme.dividerColor),
                          borderRadius:
                              BorderRadius.all(Radius.circular(AppSize.s10)))),
                ),
              ),
            ),
            const SizedBox(height: AppSize.s16),
            // Forgot Password
            Padding(
              padding: const EdgeInsets.only(right: AppPadding.p36),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  Strings.forgotPassword,
                  style: theme.textTheme.displayMedium,
                ),
              ),
            ),
            const SizedBox(height: AppSize.s25),
            // Remember me Text
            Padding(
              padding:
                  EdgeInsets.only(left: AppPadding.p28, right: AppPadding.p28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(
                    () => Checkbox(
                      activeColor: theme.primaryColor,
                      value: loginController.isRememberMeChecked.value,
                      onChanged: (bool? value) {
                        loginController.toggleRememberMe();
                      },
                      side: BorderSide(color: theme.primaryColor),
                    ),
                  ),
                  Text(
                    Strings.rememberMe,
                    style: theme.textTheme.displayMedium,
                  )
                ],
              ),
            ),
            const SizedBox(height: AppSize.s32),
            // SignIn Button
            Padding(
              padding:
                  EdgeInsets.only(left: AppPadding.p36, right: AppPadding.p36),
              child: SizedBox(
                width: double.infinity,
                height: AppSize.s50,
                child: Obx(
                  () => ElevatedButton(
                      onPressed: () {
                        loginController.login(
                            loginController.emailController.text,
                            loginController.passwordController.text);
                      },
                      style: theme.elevatedButtonTheme.style,
                      child: loginController.isLoading.value
                          ? CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation(
                                  theme.colorScheme.primary))
                          : Text(
                              Strings.signIn,
                              style: theme.textTheme.bodyLarge,
                            )),
                ),
              ),
            ),
            const SizedBox(height: AppSize.s25),
            // Create an account Text
            Center(
              child: RichText(
                  text: TextSpan(
                      text: Strings.donTHaveAccount,
                      style: theme.textTheme.bodyMedium,
                      children: [
                    TextSpan(
                        text: Strings.createAccount,
                        style: theme.textTheme.displayMedium
                            ?.copyWith(decoration: TextDecoration.underline),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.offNamed(AppPages.SIGNUP);
                          })
                  ])),
            ),
            const SizedBox(height: AppSize.s25),
          ],
        )),
      )),
    );
  }
}
