import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/controllers/auth/auth_controller.dart';
import 'package:thali_vendor/views/Login/admin_login_page.dart';

import 'package:thali_vendor/views/Login/sign_up_screen.dart';
import 'package:thali_vendor/widget/button_widget.dart';
import 'package:thali_vendor/widget/common_text_widget.dart';
import 'package:thali_vendor/widget/text_widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final isPasswordVisible = true.obs;
  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: pagesPadding,
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Form(
              key: formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  SvgPicture.asset(
                    "assets/images/onboarding_1.svg",
                    height: MediaQuery.of(context).size.height * 0.3,
                  ),
                  CommonFormField(
                      label: "Email/UserName",
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }

                        return null;
                      },
                      controller: email,
                      icon: FontAwesomeIcons.envelope),
                  Obx(
                    () => TextFormField(
                      controller: password,
                      obscureText: isPasswordVisible.value,
                      obscuringCharacter: '*',
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.lock,
                          size: 24,
                        ),
                        suffixIcon: IconButton(
                            onPressed: () {
                              isPasswordVisible.value =
                                  !isPasswordVisible.value;
                            },
                            icon: isPasswordVisible.isFalse
                                ? const Icon(Icons.visibility)
                                : const Icon(Icons.visibility_off)),
                        hintText: "**",
                        focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color(0xff999999), width: 1.0),
                            borderRadius: BorderRadius.all(Radius.circular(8))),
                        enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color(0xff999999), width: 1.0),
                            borderRadius: BorderRadius.all(Radius.circular(8))),
                        errorBorder: const OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.red, width: 1.0),
                            borderRadius: BorderRadius.all(Radius.circular(8))),
                        focusedErrorBorder: const OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.red, width: 1.0),
                            borderRadius: BorderRadius.all(Radius.circular(8))),
                      ),
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter password to continue";
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  // this is continue buttin
                  CustomeButton(
                      buttonTitle: "Continue",
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          authController.userLogin(
                              email: email.text, password: password.text);
                        }
                      }),

                  // this is for the didn't have the account button
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      mediumText(title: "Don't have an account ?"),
                      TextButton(
                          onPressed: () {
                            Get.to(() => SignUp());
                          },
                          child: mediumTextAlignBold(title: "Sign Up"))
                    ],
                  ),
                  // this is for the admin login
                  TextButton(
                      onPressed: () {
                        Get.off(() => AdminLoginScreen());
                      },
                      child: Text(
                        "Login As Admin",
                        style: ThalliTextStyle.monserrateW200
                            .copyWith(fontSize: 16),
                      ))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
