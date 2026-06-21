import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/message_const.dart';
import 'package:thali_vendor/controllers/menue/vendor_menue_controller.dart';
import 'package:thali_vendor/modules/menue/vendor_add_menue.dart';
import 'package:thali_vendor/widget/app_bar_varients.dart';
import 'package:thali_vendor/widget/button_widget.dart';
import 'package:thali_vendor/widget/custome_text_rich.dart';
import 'package:thali_vendor/widget/text_widgets.dart';

import '../../../const/upload_image.dart';
import '../../../widget/common_text_widget.dart';

class AddMenue extends StatefulWidget {
  const AddMenue({super.key});

  @override
  State<AddMenue> createState() => _AddMenueState();
}

class _AddMenueState extends State<AddMenue> {
  TextEditingController itemName = TextEditingController();
  TextEditingController itemCategory = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController discountPrice = TextEditingController();
  TextEditingController description = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  XFile? image;
  List<XFile>? images;
  @override
  void dispose() {
    super.dispose();
    itemName.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vendorMenuController = Get.put(VendorMenueController());
    return Scaffold(
      appBar: appWithBackground(title: "Add Menu"),
      body: SingleChildScrollView(
        child: Padding(
          padding: pagesPadding,
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                            fit: BoxFit.cover,
                          ),
                        )
                      : SvgPicture.asset(
                          "assets/images/business_image_holder.svg"),
                )),
                customeTextRich(title: "Item Name"),
                CommonFormFieldWithOutIcon(
                  label: "Momo",
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your item name ';
                    }

                    return null;
                  },
                  controller: itemName,
                ),
                // this is for the category
                customeTextRich(title: "Item Category"),
                CommonFormFieldWithOutIcon(
                  label: "e.g Drinks",
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your item Category ';
                    }

                    return null;
                  },
                  controller: itemCategory,
                ),
                customeTextRich(title: "Item Price"),
                CommonFormFieldWithOutIcon(
                  label: "eg 20",
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your item price ';
                    }

                    return null;
                  },
                  controller: price,
                ),
                mediumTextAlignBold(title: "Description"),
                const SizedBox(
                  height: 10,
                ),
                EditProfileForm(
                  label: "Description.",
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your item price ';
                    }

                    return null;
                  },
                  controller: description,
                  maxLine: 5,
                ),
                // this is for the discount price of the items
                const SizedBox(
                  height: 10,
                ),
                mediumTextAlignBold(title: "Discount  Price"),
                CommonFormFieldWithOutIcon(
                  label: "50",
                  keyboardType: TextInputType.number,
                  inputFormatter: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your item price ';
                    }

                    return null;
                  },
                  controller: discountPrice,
                ),

                // this is for the custome button
                CustomeButton(
                    buttonTitle: "Save",
                    onTap: () async {
                      List<String> imageData =
                          await UploadImage().uploadImages(files: images!);
                      printData(imageData.toList().toString());
                      // this is do somethings when the item ispressed
                      if (formKey.currentState!.validate()) {
                        MenuModel menueItems = MenuModel(
                            foodName: itemName.text,
                            category: itemCategory.text,
                            price: double.parse(price.text),
                            photo: imageData.first,
                            discountPercentage:
                                double.parse(discountPrice.text),
                            description: description.text);
                        vendorMenuController.createMenue(menuModel: menueItems);
                      } else {
                        showMesssage(message: "Check The Enter Value");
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
