import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/const/thaali_appbar.dart';

import '../../const/app_const.dart';
import '../../controllers/BookedTableController/booked_table_controller.dart';

class SeeAllCustomer extends StatelessWidget {
  SeeAllCustomer({super.key});
  final bookedTableController = Get.put(BookedTableController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "Customer List"),
      body: Obx(
        () => ListView.builder(
          itemCount: bookedTableController.bookedData.length,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
                onTap: () {},
                title: Text(
                  bookedTableController.bookedData[index].cUsername,
                  style: ThalliTextStyle.monserrateW400
                      .copyWith(fontSize: 16, color: GRAY_50),
                ),
                leading:  CircleAvatar(
                  child: SvgPicture.asset("assets/images/appLogo.svg"),
                ),
                trailing: IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset("assets/icons/chevron-down.svg")));
          },
        ),
      ),
    );
  }
}
