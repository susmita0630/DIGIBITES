import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/message_const.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/controllers/table/vendor_table_controller.dart';
import 'package:thali_vendor/modules/table/vendor_table_model.dart';
import 'package:thali_vendor/widget/app_bar_varients.dart';
import 'package:thali_vendor/widget/button_widget.dart';
import 'package:thali_vendor/widget/custome_text_rich.dart';

import '../../widget/common_text_widget.dart';

class CreateTable extends StatefulWidget {
  const CreateTable({super.key});

  @override
  State<CreateTable> createState() => _CreateTableState();
}

class _CreateTableState extends State<CreateTable> {
  TextEditingController tableName = TextEditingController();
  TextEditingController tablePrefix = TextEditingController();
  GlobalKey<FormState> key = GlobalKey<FormState>();
  int tableCapacity = 0;
  @override
  void dispose() {
    super.dispose();
    tableName.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vendorTableController = Get.put(VendorTableController());
    return Scaffold(
      appBar: appWithBackground(title: "Create Table"),
      body: SingleChildScrollView(
        child: Padding(
          padding: pagesPadding,
          child: Form(
            key: key,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customeTextRich(title: "prefix"),
                CommonFormFieldWithOutIcon(
                  label: "eg. Table ,sofa",
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your prefix name ';
                    }

                    return null;
                  },
                  controller: tablePrefix,
                ),
                customeTextRich(title: "Table Name "),
                CommonFormFieldWithOutIcon(
                  label: "eg. 001",
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your table name ';
                    }

                    return null;
                  },
                  controller: tableName,
                ),
                customeTextRich(title: "Capacity"),
                // this is to increment the table capacity
                Row(
                  children: [
                    IconButton(
                        onPressed: () {
                          // do somethings

                          if (tableCapacity > 0) {
                            setState(() {
                              tableCapacity = tableCapacity - 1;
                            });
                          }
                        },
                        icon: const Icon(
                          FontAwesomeIcons.minus,
                          color: Colors.black,
                          size: 20,
                        )),

                    // this is the middle text
                    Text(
                      tableCapacity.toString(),
                      style: ThalliTextStyle.monserrateW800
                          .copyWith(color: Colors.black, fontSize: 18),
                    ),
                    IconButton(
                        onPressed: () {
                          // do somethings
                          setState(() {
                            tableCapacity = tableCapacity + 1;
                          });
                        },
                        icon: const Icon(
                          Icons.add,
                          color: Colors.black,
                          size: 20,
                        )),
                  ],
                ),

                // this is for the custome button
                CustomeButton(
                    buttonTitle: "Create Table ",
                    onTap: () {
                      // this is do somethings when the item ispressed
                      if (key.currentState!.validate()) {
                        FoodTableModel tableData = FoodTableModel(
                            tName: tableName.text,
                            type: tablePrefix.text,
                            capacity: tableCapacity);
                        vendorTableController.createTable(
                            foodTableModel: tableData);
                      } else {
                        showMesssage(message: "Enter the data to Continue ");
                      }
                    })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
