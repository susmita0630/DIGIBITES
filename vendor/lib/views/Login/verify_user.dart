import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/views/Login/sign_up_screen.dart';
import 'package:thali_vendor/widget/button_widget.dart';
import 'package:thali_vendor/widget/common_text_widget.dart';
import 'package:thali_vendor/widget/text_widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../const/message_const.dart';
import '../../controllers/auth/auth_controller.dart';

class VerifyUserScreen extends StatelessWidget {
  final String emailToken;
  VerifyUserScreen({super.key, required this.emailToken});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController email = TextEditingController();
  final TextEditingController otp = TextEditingController();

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
                  TextFormField(
                    controller: otp,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(
                        Icons.lock,
                        size: 24,
                      ),
                      hintText: "**",
                      focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Color(0xff999999), width: 1.0),
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                      enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Color(0xff999999), width: 1.0),
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                      errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 1.0),
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                      focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 1.0),
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter OTP to continue";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 20,
                  ),
                  // this is continue buttin
                  CustomeButton(
                      buttonTitle: "Continue",
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          authController.verifyUser(
                              email: email.text,
                              otp: int.parse(otp.text),
                              token: emailToken);
                        } else {
                          showMesssage(
                              message: "Enter Valid Data To Continue ");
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
