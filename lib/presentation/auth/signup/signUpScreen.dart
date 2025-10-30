import 'package:dishdiscover/application/AppPages.dart';
import 'package:dishdiscover/presentation/auth/signup/signUpController.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/values/strings.dart';
import '../../../config/values/values.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final signUpController =
        Get.put(SignUpController(signUpUseCase: Get.find()));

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
                      Strings.hello,
                      style: theme.textTheme.headlineMedium,
                    ),
                    Transform.translate(
                      offset: Offset(0, -14),
                      child: Text(
                        Strings.there,
                        style: theme.textTheme.headlineSmall,
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, -20),
                      child: Text(
                        Strings.signUpQuote,
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  ],
                )),
            SizedBox(height: AppSize.s20),
            // Username TextField
            Padding(
              padding: const EdgeInsets.only(
                  left: AppPadding.p36, right: AppPadding.p36),
              child: TextFormField(
                controller: signUpController.userNameController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                cursorColor: theme.primaryColor,
                decoration: InputDecoration(
                    labelText: Strings.username,
                    labelStyle: theme.textTheme.labelLarge,
                    prefixIcon: const Icon(Icons.account_circle_rounded),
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
            // EmailID TextField
            Padding(
              padding: const EdgeInsets.only(
                  left: AppPadding.p36, right: AppPadding.p36),
              child: TextFormField(
                controller: signUpController.emailController,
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
                  controller: signUpController.passwordController,
                  obscureText: !signUpController.isPasswordHidden.value,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  cursorColor: theme.primaryColor,
                  decoration: InputDecoration(
                      labelText: Strings.password,
                      labelStyle: theme.textTheme.labelLarge,
                      prefixIcon: const Icon(Icons.password_rounded),
                      suffixIcon: IconButton(
                        onPressed: () {
                          signUpController.togglePasswordVisibility();
                        },
                        icon: Icon(signUpController.isPasswordHidden.value
                            ? Icons.visibility
                            : Icons.visibility_off),
                      ),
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
            const SizedBox(height: AppSize.s25),
            // Dropdown for Skill Level
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppPadding.p36),
              child: DropdownButtonFormField<String>(
                value: signUpController.selectedSkillLevel.value,
                items: signUpController.skillLevels.map((String level) {
                  return DropdownMenuItem<String>(
                    value: level,
                    child: Text(level),
                  );
                }).toList(),
                decoration: InputDecoration(
                  labelText: 'Cooking Skill Level',
                  prefixIcon: const Icon(Icons.school),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: theme.dividerColor),
                    borderRadius: BorderRadius.circular(AppSize.s10),
                  ),
                ),
                isExpanded: true,
                onChanged: (newValue) {
                  if (newValue != null) {
                    signUpController.updateSkillLevel(newValue);
                  }
                },
              ),
            ),
            const SizedBox(height: AppSize.s25),
            // Privacy Policy Checkbox & Text
            Padding(
              padding:
                  EdgeInsets.only(left: AppPadding.p28, right: AppPadding.p28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(
                    () => Checkbox(
                      activeColor: theme.primaryColor,
                      value: signUpController.isRememberMeChecked.value,
                      onChanged: (bool? value) {
                        signUpController.toggleRememberMe();
                      },
                      side: BorderSide(color: theme.primaryColor),
                    ),
                  ),
                  RichText(
                      text: TextSpan(
                          text: "I have read and agree to the\n",
                          style: theme.textTheme.bodySmall,
                          children: <TextSpan>[
                        TextSpan(
                            text: "Terms and Conditions",
                            style: theme.textTheme.labelSmall),
                        TextSpan(
                            text: " and the ",
                            style: theme.textTheme.bodySmall),
                        TextSpan(
                            text: "Privacy and Policy",
                            style: theme.textTheme.labelSmall),
                      ]))
                ],
              ),
            ),
            const SizedBox(height: AppSize.s32),
            // Create Account Button
            Padding(
              padding:
                  EdgeInsets.only(left: AppPadding.p36, right: AppPadding.p36),
              child: SizedBox(
                width: double.infinity,
                height: AppSize.s50,
                child: Obx(
                  () => ElevatedButton(
                      onPressed: () {
                        signUpController.signUp(
                            signUpController.userNameController.text,
                            signUpController.emailController.text,
                            signUpController.passwordController.text,
                            signUpController.selectedSkillLevel.value);
                      },
                      style: theme.elevatedButtonTheme.style,
                      child: signUpController.isLoading.value
                          ? CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation(
                                  theme.colorScheme.primary))
                          : Text(
                              Strings.createAccount,
                              style: theme.textTheme.bodyLarge,
                            )),
                ),
              ),
            ),
            const SizedBox(height: AppSize.s25),
            // SignIn Text
            Center(
              child: RichText(
                  text: TextSpan(
                      text: Strings.alreadyHaveAccount,
                      style: theme.textTheme.bodyMedium,
                      children: [
                    TextSpan(
                        text: Strings.signIn,
                        style: theme.textTheme.displayMedium
                            ?.copyWith(decoration: TextDecoration.underline),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.offAllNamed(AppPages.LOGIN);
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
