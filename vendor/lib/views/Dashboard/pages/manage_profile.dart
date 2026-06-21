import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/services/local_storage_services.dart';
import 'package:thali_vendor/views/Login/login_screen.dart';
import 'package:thali_vendor/views/ManageMenue/manage_menu_home.dart';
import 'package:thali_vendor/views/customer/see_all_customer.dart';
import 'package:thali_vendor/views/manageTables/manage_tables_home.dart';
import 'package:thali_vendor/widget/app_bar_varients.dart';

import '../../myDayTransition/view_my_day_transation.dart';

class ManageProfile extends StatelessWidget {
  const ManageProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appWithBackground(title: "Manage Profile"),
      body: SingleChildScrollView(
        child: Padding(
          padding: pagesPadding,
          child: Column(
            children: [
              // Container(
              //   decoration: BoxDecoration(
              //       border: Border.all(
              //         color: themeColor,
              //       ),
              //       borderRadius: BorderRadius.circular(8)),
              //       child: ,
              // )
              // Card(
              //   shape: RoundedRectangleBorder(
              //       side: const BorderSide(color: themeColor, width: 1.0),
              //       borderRadius: BorderRadius.circular(8)),
              //   child: ListTile(
              //     leading: const CircleAvatar(
              //       radius: 20,
              //       backgroundColor: Colors.cyan,
              //       backgroundImage: NetworkImage(
              //           "https://st3.depositphotos.com/1007566/13175/v/450/depositphotos_131750410-stock-illustration-woman-female-avatar-character.jpg"),
              //     ),
              //     title: Text(
              //       "The Chowk Cafe",
              //       style: ThalliTextStyle.monserrateW800
              //           .copyWith(fontSize: 18, color: Colors.black),
              //     ),
              //     subtitle: Text(
              //       "The Chowk Cafe",
              //       style: ThalliTextStyle.monserrateW400
              //           .copyWith(fontSize: 16, color: Colors.black),
              //     ),
              //     trailing: SvgPicture.asset("assets/icons/chevron-right.svg"),
              //   ),
              // ),

              CustomeListTile(
                  title: "Menu",
                  imagePath: "assets/icons/menu.svg",
                  onTap: () {
                    Get.to(() => ManageMenueHome());
                  }),
              CustomeListTile(
                  title: "Table and Space",
                  imagePath: "assets/icons/tables.svg",
                  onTap: () {
                    Get.to(() => ManageTableHome());
                  }),
              CustomeListTile(
                  title: "Customer",
                  imagePath: "assets/icons/customer.svg",
                  onTap: () {
                    Get.to(() => SeeAllCustomer());
                  }),
              CustomeListTile(
                  title: "Payment",
                  imagePath: "assets/icons/shield.svg",
                  onTap: () {
                    Get.to(() => TransactionListScreen());
                  }),
              ListTile(
                onTap: () {
                  Get.offAll(() => LoginScreen());
                  LocalStorageServices().saveLoginStatus(isLogin: false);
                },
                leading: CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white30,
                  child: SvgPicture.asset(
                    "assets/icons/log-out.svg",
                    colorFilter:
                        const ColorFilter.mode(Colors.red, BlendMode.srcIn),
                  ),
                ),
                title: Text(
                  "Log Out",
                  style: ThalliTextStyle.monserrateW800
                      .copyWith(fontSize: 18, color: Colors.red),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CustomeListTile extends StatelessWidget {
  final String title, imagePath;
  final Function onTap;
  const CustomeListTile(
      {super.key,
      required this.title,
      required this.imagePath,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        onTap();
      },
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.white30,
        child: SvgPicture.asset(imagePath),
      ),
      title: Text(
        title,
        style: ThalliTextStyle.monserrateW800
            .copyWith(fontSize: 18, color: Colors.black),
      ),
      trailing: SvgPicture.asset("assets/icons/chevron-right.svg"),
    );
  }
}
