import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/controllers/userController/user_controller.dart';
import 'package:thali_customer/services/local_storage_services.dart';
import 'package:thali_customer/views/Dashboard/pages/order_history.dart';
import 'package:thali_customer/views/DetailsPage/my_reviews_page.dart';

import 'package:thali_customer/views/DetailsPage/profile_details_page.dart';
import 'package:thali_customer/views/Login/login_screen.dart';

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final userDataController = Get.put(UserDataController());
    userDataController.getUserProfileData();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: pagesPadding,
          child: Column(
            children: [
              // this is for the name and the image of the customer
              const MyProfileCard(),
              // this is for the tile of the items
              const SizedBox(height: 50),
              customeListTile(
                title: "My Details",
                icon: "user.svg",
                onTap: () {
                  Get.to(() => const MyDetailsPage());
                },
              ),
              customeListTile(
                title: "Order History",
                icon: "statement.svg",
                onTap: () {
                  Get.to(() => OrderHistoryPage());
                },
              ),
              customeListTile(
                title: "Get Help",
                icon: "help-circle.svg",
                onTap: () {},
              ),
              customeListTile(
                title: "My Rating",
                icon: "info.svg",
                onTap: () {
                  Get.to(() => DisplayMyReviews());
                },
              ),
              // this is for delete account

              // this is for logout
              ListTile(
                onTap: () {
                  LocalStorageServices().saveLoginStatus(isLogin: false);
                  Get.offAll(() => LoginScreen());
                },
                leading: SvgPicture.asset(
                  "$ICON_IMAGE_PATH/log-out.svg",
                  height: 24,
                  width: 24,
                  colorFilter: const ColorFilter.mode(
                    Colors.red,
                    BlendMode.srcIn,
                  ),
                ),
                title: Text(
                  "Log Out ",
                  style: ThalliTextStyle.poppins500.copyWith(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget customeListTile({
    required String title,
    required String icon,
    required Function onTap,
  }) {
    return ListTile(
      onTap: () {
        onTap();
      },
      leading: SvgPicture.asset(
        "$ICON_IMAGE_PATH/$icon",
        height: 24,
        width: 24,
      ),
      title: Text(
        title,
        style: ThalliTextStyle.poppins500.copyWith(
          fontSize: 16,
          color: Colors.black,
        ),
      ),
      trailing: SvgPicture.asset(
        "$ICON_IMAGE_PATH/chevron-right.svg",
        height: 24,
        width: 24,
      ),
    );
  }
}

class MyProfileCard extends StatelessWidget {
  const MyProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final userDataController = Get.put(UserDataController());
    return Row(
      children: [
        Obx(
          () => CircleAvatar(
            radius: 40,
            backgroundColor: Colors.red,
            backgroundImage: userDataController.userProfileData.isEmpty
                ? null
                : NetworkImage(
                    userDataController.userProfileData.first.photo.first,
                  ),
          ),
        ),
        const SizedBox(width: 10),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Text(
                userDataController.userProfileData.isEmpty
                    ? "Create Profile"
                    : userDataController.userProfileData.first.username,
                style: ThalliTextStyle.poppins600.copyWith(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ),
            Obx(
              () => Text(
                userDataController.userProfileData.isEmpty
                    ? "Create Profile"
                    : userDataController.userProfileData.first.about,
                style: ThalliTextStyle.poppins600.copyWith(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ),
            Text(
              "0 points ",
              style: ThalliTextStyle.poppins400.copyWith(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
