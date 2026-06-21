import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:thali_customer/modules/menue/customer_menue_model.dart';

import '../../controllers/menue/customer_menue_controller.dart';
import '../Dashboard/pages/home_page.dart';

class SeeNotLoginRestaurentMenue extends StatelessWidget {
  final String restUserName;

  SeeNotLoginRestaurentMenue({super.key, required this.restUserName});

  final displayMenue = Get.put(CustomerMenueController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("$restUserName Menue")),
      body: FutureBuilder<List<MenuModel>>(
        future: displayMenue.getFilteredMenueDatawithOutLogin(
          filterString: "limit=500&r_username=$restUserName",
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(), // Show loading indicator while fetching data
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
              ), // Show error message if fetching data fails
            );
          } else if (snapshot.data!.isEmpty) {
            return const Center(child: Text("No Data Available"));
          } else {
            return GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 5,
                crossAxisSpacing: 5,
              ),
              itemCount: snapshot.data!.length,
              itemBuilder: (BuildContext context, int index) {
                final menu = snapshot.data![index];

                return PopularFoodItem(isNotLogin: "Y", menuData: menu);
              },
            );
          }
        },
      ),
    );
  }
}
