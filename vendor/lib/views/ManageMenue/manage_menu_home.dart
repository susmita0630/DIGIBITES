import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/const/thaali_appbar.dart';
import 'package:thali_vendor/controllers/menue/vendor_menue_controller.dart';
import 'package:thali_vendor/views/ManageMenue/addmenue/add_menue.dart';
import 'package:thali_vendor/views/ManageMenue/addmenue/updateMenue.dart';

import 'package:thali_vendor/widget/button_widget.dart';

import '../../const/app_const.dart';
import '../../modules/menue/vendor_add_menue.dart';

class ManageMenueHome extends StatelessWidget {
  ManageMenueHome({super.key});
  final vendorMenueController = Get.put(VendorMenueController());
  final totalMenueItems = 0.obs;
  _fetchData() async {
    await Get.put(VendorMenueController()).getMenueItems();
    totalMenueItems.value = vendorMenueController.menuItems.length;
  }

  @override
  Widget build(BuildContext context) {
    _fetchData();
    final vendorMenueController = Get.put(VendorMenueController());
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "Menue"),
      body: Obx(
        () => vendorMenueController.isMeneuLoaded.isFalse
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Padding(
                padding: pagesPadding,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          border: Border.all(color: E5E5E575),
                          borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Summary",
                            style: ThalliTextStyle.monserrateW400
                                .copyWith(fontSize: 14, color: Colors.black),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Text(
                              "Menue",
                              style: ThalliTextStyle.monserrateW200
                                  .copyWith(fontSize: 14, color: Colors.black),
                            ),
                          ),

                          // this is the row defining the table space and the able related data
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: columnText(
                                    value: totalMenueItems.toString(),
                                    title: "Total Menue Items",
                                    textColors: Colors.black45),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                  child: CustomeButton(
                                      buttonTitle: "Create Menue",
                                      onTap: () {
                                        Get.to(() => const AddMenue());
                                      })),
                            ],
                          )
                        ],
                      ),
                    ),
                    // this is for the table edit options
                    Expanded(
                      child: Obx(
                        () => ListView.builder(
                          itemCount: vendorMenueController.menuItems.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: ListTile(
                                onTap: () {
                                  showModalBottomSheet(
                                      context: context,
                                      showDragHandle: true,
                                      builder: (context) {
                                        return IntrinsicHeight(
                                          child: buttonSheet(
                                              vendorMenueController
                                                  .menuItems[index]),
                                        );
                                      });
                                },
                                title: Text(
                                  vendorMenueController
                                      .menuItems[index].foodName,
                                  style: ThalliTextStyle.monserrateW400
                                      .copyWith(fontSize: 16, color: GRAY_50),
                                ),
                                leading: vendorMenueController
                                            .menuItems[index].photo !=
                                        null
                                    ? CircleAvatar(
                                        backgroundImage: NetworkImage(
                                          vendorMenueController
                                              .menuItems[index].photo!,
                                        ),
                                      )
                                    : const CircleAvatar(
                                        backgroundImage: NetworkImage(
                                          "https://www.eatthis.com/wp-content/uploads/sites/4/2019/07/pizza-burger.jpg",
                                        ),
                                      ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Rs ${vendorMenueController.menuItems[index].price}",
                                      style: ThalliTextStyle.monserrateW800
                                          .copyWith(
                                              fontSize: 14,
                                              color: Colors.green),
                                    ),
                                    IconButton(
                                        onPressed: () {},
                                        icon: SvgPicture.asset(
                                            "assets/icons/chevron-down.svg"))
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

// this is for the buton buttonsheet
  Widget buttonSheet(MenuModel menueData) {
    return Container(
      padding: pagesPadding,
      width: Get.width,
      height: Get.height / 1.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Menue Items Description",
            style: ThalliTextStyle.monserrateW800.copyWith(fontSize: 16),
          ),
          ListTile(
            title: Text(menueData.foodName,
                style: ThalliTextStyle.monserrateW400
                    .copyWith(fontSize: 14, color: Colors.black)),
            leading: CircleAvatar(
              backgroundImage: NetworkImage(menueData.photo ??
                  "https://www.eatthis.com/wp-content/uploads/sites/4/2019/07/pizza-burger.jpg"),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Rs${menueData.price}",
                    style: ThalliTextStyle.monserrateW800
                        .copyWith(fontSize: 14, color: Colors.green)),
                IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset("assets/icons/chevron-down.svg")),
              ],
            ),
          ),

          // this is for the edit and delete table
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                  onPressed: () {
                    Get.to(() => UpdateMenue(
                          menueData: menueData,
                        ));
                  },
                  icon: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.red.shade100,
                        child: Center(
                            child: SvgPicture.asset(
                          "assets/icons/edit.svg",
                          height: 24,
                          width: 24,
                          colorFilter: const ColorFilter.mode(
                              Colors.black, BlendMode.srcIn),
                        )),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        "Edit",
                        style: ThalliTextStyle.monserrateW400
                            .copyWith(fontSize: 14, color: Colors.black),
                      )
                    ],
                  )),
              IconButton(
                  onPressed: () {
                    vendorMenueController.deleteMenueItems(
                        menueId: menueData.id!);
                  },
                  icon: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.red.shade100,
                        child: Center(
                            child: SvgPicture.asset(
                          "assets/icons/trash-2.svg",
                          height: 24,
                          width: 24,
                          colorFilter: const ColorFilter.mode(
                              Colors.red, BlendMode.srcIn),
                        )),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        "Delete",
                        style: ThalliTextStyle.monserrateW400
                            .copyWith(fontSize: 14, color: Colors.black),
                      )
                    ],
                  ))
            ],
          )
        ],
      ),
    );
  }

  Widget columnText(
      {required String value,
      required String title,
      required Color textColors}) {
    return Column(
      children: [
        Text(
          value,
          style: ThalliTextStyle.monserrateW400
              .copyWith(fontSize: 14, color: textColors),
        ),
        Text(
          title,
          style: ThalliTextStyle.monserrateW400
              .copyWith(fontSize: 14, color: textColors),
        )
      ],
    );
  }
}
