import 'dart:io';

import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/thaali_appbar.dart';
import 'package:thali_customer/const/upload_image.dart';
import 'package:thali_customer/controllers/userController/user_controller.dart';
import 'package:thali_customer/widget/button_widget.dart';

import '../../widget/common_text_widget.dart';

class MyDetailsPage extends StatefulWidget {
  const MyDetailsPage({super.key});

  @override
  State<MyDetailsPage> createState() => _MyDetailsPageState();
}

class _MyDetailsPageState extends State<MyDetailsPage> {
  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController about = TextEditingController();
  XFile? image;
  List<XFile>? images;
  final userDataController = Get.put(UserDataController());
  @override
  void initState() {
    super.initState();
    userDataController.getUserProfileData();
    if (userDataController.userProfileData.isEmpty) {
      // create profile when empty
    } else {
      // set the value to the text fields

      phoneNumber.text = userDataController.userProfileData.first.phoneNumber;
      about.text = userDataController.userProfileData.first.about ?? "";
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    userDataController.getUserProfileData();
    setState(() {});
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "MyProfile"),
      body: Padding(
        padding: pagesPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: GestureDetector(
                  onTap: () {
                    pickImage();
                  },
                  child: Obx(
                    () => CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.red,
                      backgroundImage:
                          image != null ? FileImage(File(image!.path)) : null,
                      child: image != null
                          ? null
                          : userDataController.userProfileData.isEmpty
                              ? null
                              : userDataController
                                      .userProfileData.first.photo.isEmpty
                                  ? null
                                  : Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          image: DecorationImage(
                                              image: NetworkImage(
                                                userDataController
                                                    .userProfileData
                                                    .first
                                                    .photo
                                                    .first,
                                              ),
                                              fit: BoxFit.cover)),
                                    ),
                    ),
                  ),
                ),
              ),
              CommonFormField(
                  label: "Phone Number",
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your PhoneNumber';
                    }

                    return null;
                  },
                  controller: phoneNumber,
                  icon: FontAwesomeIcons.mobile),

              CommonFormField(
                label: "About You",
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Describe About YourSelf';
                  }

                  return null;
                },
                controller: about,
                maxLine: 5,
              ),

              // this is according to the response of the user display data
              Obx(
                () => CustomeButton(
                  buttonTitle: userDataController.userProfileData.isEmpty
                      ? "Create Profile"
                      : "Update Profile",
                  borderRadius: 10,
                  textColor: Colors.black,
                  onTap: () async {
                    // check for if data is present
                    if (userDataController.userProfileData.isEmpty) {
                      // this is  to add the data
                      if (image != null) {
                        List<String> imageUrls =
                            await UploadImage().uploadImages(files: images!);

                        userDataController.addUserProfile(
                            photoToChange: imageUrls,
                            phoneNumber: phoneNumber.text,
                            about: about.text);
                      }
                    } else {
                      // this is to update the data
                      if (image != null &&
                          (userDataController
                                      .userProfileData.first.phoneNumber !=
                                  phoneNumber.text ||
                              userDataController.userProfileData.first.about !=
                                  about.text)) {
                        List<String> imageUrls =
                            await UploadImage().uploadImages(files: images!);
                        userDataController.updateCustomeProfilePhoto(
                            photoToChange: userDataController
                                .userProfileData.first.photo.first,
                            photToReplace: imageUrls.first);
                        userDataController.updateUserOtherProfile(
                            phoneNumber: phoneNumber.text.isEmpty
                                ? userDataController
                                    .userProfileData.first.phoneNumber
                                : phoneNumber.text,
                            about: about.text.isEmpty
                                ? userDataController.userProfileData.first.about
                                : phoneNumber.text);
                      } else {
                        userDataController.updateUserOtherProfile(
                            phoneNumber: phoneNumber.text.isEmpty
                                ? userDataController
                                    .userProfileData.first.phoneNumber
                                : phoneNumber.text,
                            about: about.text.isEmpty
                                ? userDataController.userProfileData.first.about
                                : about.text);
                      }
                    }
                    // if data is present update
                  },
                  buttonColors: const Color(0xffFBDE3F),
                ),
              ),
            ],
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
