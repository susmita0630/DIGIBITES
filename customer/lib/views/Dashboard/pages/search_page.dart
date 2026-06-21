import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/const/thaali_appbar.dart';
import 'package:thali_customer/views/Dashboard/pages/home_page.dart';

import '../../../controllers/menue/customer_menue_controller.dart';
import '../../../modules/menue/customer_menue_model.dart';
import '../../../widget/search_bar.dart';

class ItemSearchPage extends StatefulWidget {
  const ItemSearchPage({super.key});

  @override
  State<ItemSearchPage> createState() => _ItemSearchPageState();
}

class _ItemSearchPageState extends State<ItemSearchPage> {
  final TextEditingController searchController = TextEditingController();
  final displayMenue = Get.put(CustomerMenueController());
  String searchData = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "Search"),
      body: SafeArea(
        child: Padding(
          padding: pagesPadding,
          child: Column(
            children: [
              ThaliSearchBar(
                controller: searchController,
                hintText: "hintText",
                onSettingsTap: () {},
                onSearch: (value) {
                  setState(() {
                    searchData = value;
                  });
                },
              ),
              const SizedBox(
                height: 20,
              ),
              Expanded(
                  child: FutureBuilder<List<MenuModel>>(
                      future: displayMenue.getFilteredMenueData(
                          filterString: "limit=500"),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child:
                                CircularProgressIndicator(), // Show loading indicator while fetching data
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text(
                                'Error: ${snapshot.error}'), // Show error message if fetching data fails
                          );
                        } else {
                          // this is the local filter for the fetched data

                          List<MenuModel> menuData = [];
                          if (searchController.text.isEmpty) {
                            menuData = snapshot.data!;
                          } else {
                            menuData = snapshot.data!
                                .where((element) => element.foodName
                                    .toLowerCase()
                                    .startsWith(searchData.toLowerCase()))
                                .toList();
                          }

                          if (menuData.isEmpty) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                    "assets/images/nosearchitems.svg"),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  "No Search Items Found !",
                                  style: ThalliTextStyle.poppins600.copyWith(
                                      fontSize: 14, color: Colors.black),
                                )
                              ],
                            );
                          }
                          return GridView.builder(
                            shrinkWrap: true,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 5,
                                    crossAxisSpacing: 5),
                            itemCount: menuData.length,
                            itemBuilder: (BuildContext context, int index) {
                              final menu = menuData[index];
                              return PopularFoodItem(
                                menuData: menu,
                              );
                            },
                          );
                        }
                      })),
            ],
          ),
        ),
      ),
    );
  }
}
