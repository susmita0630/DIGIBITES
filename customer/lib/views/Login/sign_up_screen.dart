import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:thali_customer/controllers/Auth/customer_auth_controller.dart';
import 'package:thali_customer/modules/Auth/customer_register_model.dart';
import 'package:thali_customer/views/Login/login_screen.dart';
import 'package:thali_customer/widget/button_widget.dart';
import 'package:thali_customer/widget/text_widgets.dart';

import '../../const/app_const.dart';
import '../../const/message_const.dart';
import '../../widget/common_text_widget.dart';

class SignUp extends StatelessWidget {
  SignUp({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController userName = TextEditingController();
  final isPasswordVisible = true.obs;
  @override
  Widget build(BuildContext context) {
    final authcontroller = Get.put(AuthController());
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
                      label: "UserName",
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your UserName';
                        }

                        return null;
                      },
                      controller: userName,
                      icon: FontAwesomeIcons.user),
                  CommonFormField(
                      label: "Email",
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!RegExp(
                                r'^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$')
                            .hasMatch(value)) {
                          return 'Invalid email format';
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
                        // check if the user is validated or not
                        if (formKey.currentState!.validate()) {
                          CustomerRegisterModel customerData =
                              CustomerRegisterModel(
                                  email: email.text,
                                  password: password.text,
                                  userName: userName.text);
                          authcontroller.registerUser(userData: customerData);
                        } else {
                          // show the error  that user is not validated
                          showMesssage(message: "Please Validate Data");
                        }
                      }),

                  // this is for the didn't have the account button
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      mediumText(title: "Already have an account ?"),
                      TextButton(
                          onPressed: () {
                            Get.to(() => LoginScreen());
                          },
                          child: mediumTextAlignBold(title: "Login"))
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
