import 'package:flutter/material.dart';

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

import '../../../widget/common_text_widget.dart';

class UpdateMenue extends StatefulWidget {
  final MenuModel menueData;
  const UpdateMenue({super.key, required this.menueData});

  @override
  State<UpdateMenue> createState() => _AddMenueState();
}

class _AddMenueState extends State<UpdateMenue> {
  TextEditingController itemName = TextEditingController();
  TextEditingController itemCategory = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController discountPrice = TextEditingController();
  TextEditingController description = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  XFile? image;
  List<XFile>? images;
  @override
  void initState() {
    super.initState();
    itemName.text = widget.menueData.foodName;
    itemCategory.text = widget.menueData.category;
    price.text = widget.menueData.price.toString();
    discountPrice.text = widget.menueData.discountPercentage.toString();
    description.text = widget.menueData.description ?? "";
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
                        onTap: () {},
                        child: Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(
                                    widget.menueData.photo ??
                                        "https://www.eatthis.com/wp-content/uploads/sites/4/2019/07/pizza-burger.jpg",
                                  ))),
                        ))),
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
                      if (formKey.currentState!.validate()) {
                        Map<String, dynamic> updateData = {};
                        if (itemName.text != widget.menueData.foodName) {
                          updateData['food_name'] = itemName.text;
                        }
                        if (itemCategory.text != widget.menueData.category) {
                          updateData['category'] = itemCategory.text;
                        }
                        if (double.parse(price.text) !=
                            widget.menueData.price) {
                          updateData['price'] = double.parse(price.text);
                        }
                        if (double.parse(discountPrice.text) !=
                            widget.menueData.discountPercentage) {
                          updateData['discount_percentage'] =
                              double.parse(discountPrice.text);
                        }
                        if (description.text != widget.menueData.description) {
                          updateData['description'] = description.text;
                        }

                        // Pass updateData to your API call
                        vendorMenuController.updateMenueItems(
                            menueId: widget.menueData.id!,
                            updateData: updateData);
                      } else {
                        showMesssage(message: "Check The Entered Value");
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
