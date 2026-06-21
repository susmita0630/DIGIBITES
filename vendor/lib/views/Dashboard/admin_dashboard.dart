import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/controllers/adminController/approve_vendor_request_controller.dart';
import 'package:thali_vendor/views/Login/login_screen.dart';

class AdminDashboard extends StatelessWidget {
  AdminDashboard({super.key});
  final adminController = Get.put(AdminController());
  _fetchData() async {
    await adminController.getVendorRequest();
  }

  @override
  Widget build(BuildContext context) {
    _fetchData();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Admin Dashboard",
          style: ThalliTextStyle.monserrateW400.copyWith(fontSize: 20),
        ),
        actions: [
          IconButton(
              onPressed: () {
                Get.offAll(() => LoginScreen());
              },
              icon: SvgPicture.asset(
                "assets/icons/log-out.svg",
                colorFilter:
                    const ColorFilter.mode(Colors.red, BlendMode.srcIn),
              ))
        ],
      ),
      body: Padding(
        padding: pagesPadding,
        child: Obx(
          () => adminController.requestData.isEmpty
              ? Center(
                  child: Column(
                  children: [
                    SvgPicture.asset("assets/images/noOrder.svg"),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "No Vendor Request",
                      style:
                          ThalliTextStyle.monserrateW800.copyWith(fontSize: 18),
                    ),
                  ],
                ))
              : ListView.builder(
                  itemCount: adminController.requestData.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: const BorderSide(color: ffc532)),
                        leading: CircleAvatar(
                          backgroundColor: Colors.red,
                          backgroundImage: NetworkImage(
                              adminController.requestData[index].photo.first),
                        ),
                        title: Text(
                          adminController.requestData[index].username,
                          style: ThalliTextStyle.monserrateW400
                              .copyWith(fontSize: 18),
                        ),
                        subtitle: Text(
                          adminController.requestData[index].email,
                          style: ThalliTextStyle.monserrateW200
                              .copyWith(fontSize: 16),
                        ),
                        trailing: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8))),
                            onPressed: () async {
                              adminController.acceptRequest(
                                  userName: adminController
                                      .requestData[index].username);
                              await adminController.getVendorRequest();
                            },
                            child: Text(
                              "Approve",
                              style: ThalliTextStyle.monserrateW400
                                  .copyWith(fontSize: 14, color: Colors.green),
                            )),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
