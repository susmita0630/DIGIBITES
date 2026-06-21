import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/const/text_style_const.dart';
import 'package:thali_vendor/widget/app_bar_varients.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appWithBackground(title: "Activity"),
      body: Padding(
        padding: pagesPadding,
        child: ListView.builder(
          itemCount: 100,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Container(
                width: Get.width,
                decoration: ShapeDecoration(
                  color: const Color(0xFFF5F5F5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 8,
                    backgroundColor:
                        index % 2 == 0 ? Colors.amber : Colors.blue,
                  ),
                  title: Text(
                    "Just created a dish ",
                    style: ThalliTextStyle.monserrateW800
                        .copyWith(fontSize: 14, color: Colors.black),
                  ),
                  trailing: Text(
                    "11-25-2023,09:30 PM",
                    style: ThalliTextStyle.monserrateW200
                        .copyWith(fontSize: 12, color: Colors.black),
                  ),
                  subtitle: Text(
                    "Dish name tubag of NRS 500 has been created by ashish basaula ",
                    style: ThalliTextStyle.monserrateW200
                        .copyWith(fontSize: 12, color: Colors.black),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
