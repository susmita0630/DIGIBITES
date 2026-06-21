import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:image_picker/image_picker.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/message_const.dart';
import 'package:thali_vendor/const/profile_upload_image.dart';

import 'package:thali_vendor/controllers/auth/auth_controller.dart';
import 'package:thali_vendor/controllers/location/user_location_controller.dart';

import 'package:thali_vendor/modules/Auth/user_register_model.dart';

import 'package:thali_vendor/widget/app_bar_varients.dart';
import 'package:thali_vendor/widget/button_widget.dart';
import 'package:thali_vendor/widget/custome_text_rich.dart';
import 'package:thali_vendor/widget/text_widgets.dart';

import '../../../widget/common_text_widget.dart';

class BusinessDetails extends StatefulWidget {
  final String email;
  final String password;
  final String userName;
  const BusinessDetails(
      {super.key,
      required this.email,
      required this.password,
      required this.userName});

  @override
  State<BusinessDetails> createState() => _BusinessDetailsState();
}

class _BusinessDetailsState extends State<BusinessDetails> {
  final TextEditingController businessAbout = TextEditingController();
  final TextEditingController businessPhoneNumber = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  XFile? image;
  List<XFile>? images;
  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());
    final userLocationController = Get.put(GetUserLocationController());
    return Scaffold(
      appBar: noBackGroundAppBar(title: "Business details"),
      body: SingleChildScrollView(
        child: Padding(
          padding: pagesPadding,
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: mediumTextAlignBold(title: "Business Image")),
                const SizedBox(
                  height: 10,
                ),
                Center(
                    child: GestureDetector(
                  onTap: () {
                    pickImage();
                  },
                  child: image != null
                      ? Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Image.file(
                            File(image!.path),
                            fit: BoxFit.contain,
                          ),
                        )
                      : SvgPicture.asset(
                          "assets/images/business_image_holder.svg"),
                )),

                const SizedBox(
                  height: 25,
                ),

                // this is phone number field validation
                customeTextRich(title: "Enter Phone Number"),
                PhoneNumberForm(
                  controller: businessPhoneNumber,
                ),
                // this is for the business description
                customeTextRich(title: "About Business"),
                CommonFormFieldWithOutIcon(
                  label: "Eg. The chowk Cafe",
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Business Details';
                    }

                    return null;
                  },
                  controller: businessAbout,
                  maxLine: 5,
                ),
                // this is common button
                CustomeButton(
                    buttonTitle: "Continue",
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        List<String> imageData = await UploadImageProfile()
                            .uploadImages(
                                files: images!, userName: widget.userName);
                        printData(imageData.toList().toString());
                        UserRegisterModel userRegisterBusinessModel =
                            UserRegisterModel(
                                userName: widget.userName,
                                password: widget.password,
                                email: widget.email,
                                phoneNumber:
                                    int.parse(businessPhoneNumber.text),
                                about: businessAbout.text,
                                lat: userLocationController.userLat.value,
                                long: userLocationController.userLong.value,
                                photo: imageData.first,
                                warcode: "aashishbro");
                        authController.registerUser(
                            userData: userRegisterBusinessModel);
                      } else {
                        showMesssage(
                            message: "Please Enter Correct Information");
                      }
                    })
              ],
            ),
          ),
        ),
      ),
    );
  }

  void pickImage() async {
    ImagePicker picker = ImagePicker();
    final List<XFile> imageData = await picker.pickMultiImage();
    setState(() {
      if (imageData.isNotEmpty) {
        image = imageData.first;
      }
      images = imageData;
    });
  }
}
