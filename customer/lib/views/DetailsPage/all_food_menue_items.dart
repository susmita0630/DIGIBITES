import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/thaali_appbar.dart';
import 'package:thali_customer/controllers/menue/customer_menue_controller.dart';

import '../../modules/menue/customer_menue_model.dart';
import '../Dashboard/pages/home_page.dart';

class AllFoodItems extends StatelessWidget {
  AllFoodItems({super.key});
  final displayMenue = Get.put(CustomerMenueController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "All Menu Items"),
      body: FutureBuilder<List<MenuModel>>(
          future: displayMenue.getFilteredMenueData(filterString: "sort=count"),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child:
                    CircularProgressIndicator(), // Show loading indicator while fetching data
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text(
                    'Error: ${snapshot.error}'), // Show error message if fetching data fails
              );
            } else if (snapshot.data!.isEmpty) {
              return const Text("No Data Available");
            } else {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, mainAxisSpacing: 5, crossAxisSpacing: 5),
                itemCount: snapshot.data!.length,
                itemBuilder: (BuildContext context, int index) {
                  final menu = snapshot.data![index];

                  return PopularFoodItem(
                    menuData: menu,
                  );
                },
              );
            }
          }),
    );
  }
}
