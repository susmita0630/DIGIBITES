import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/controllers/menue/customer_menue_controller.dart';
import 'package:thali_customer/controllers/userController/user_controller.dart';
import 'package:thali_customer/modules/menue/customer_menue_model.dart';
import 'package:thali_customer/views/Dashboard/pages/search_page.dart';
import 'package:thali_customer/views/DetailsPage/all_items_according_to_category.dart';

import 'package:thali_customer/views/DetailsPage/food_details_page.dart';
import 'package:thali_customer/widget/circular_avatar_button.dart';

class ThaliHomePage extends StatelessWidget {
  ThaliHomePage({super.key});
  final searchController = TextEditingController();
  final displayMenue = Get.put(CustomerMenueController());
  _fetchData() async {
    await displayMenue.getCategory();
  }

  @override
  Widget build(BuildContext context) {
    _fetchData();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: pagesPadding,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ThaliHomeNavBar(),
                // this is for the thali search bar

                GestureDetector(
                  onTap: () {
                    Get.to(() => const ItemSearchPage());
                  },
                  child: Container(
                    height: 50, // Adjust height as needed
                    decoration: BoxDecoration(
                      color:
                          Colors.grey.shade200, // Customizable background color
                      borderRadius: BorderRadius.circular(100),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Flexible(child: Text("Search Menue Items")),
                        const SizedBox(width: 8), // Adjust spacing as needed
                        const VerticalDivider(
                          endIndent: 10,
                          thickness: 2, // Thickness of the line in pixels
                          color: Colors.grey, // Color of the line
                          indent: 10,
                          // Padding around the line
                        ),
                        InkWell(
                          onTap: () {},
                          child:
                              SvgPicture.asset("$ICON_IMAGE_PATH/settings.svg"),
                        ),
                      ],
                    ),
                  ),
                ),

                // this is for the top category items

                Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  height: 100,
                  child: Obx(
                    () => ListView.builder(
                      shrinkWrap: true,
                      itemCount: displayMenue.categoryModel.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context, int index) {
                        return GestureDetector(
                          onTap: () {
                            Get.to(() => ItemsAccordingToCategory(
                                  catId: displayMenue.categoryModel[index].id,
                                  categoryName: displayMenue
                                      .categoryModel[index].category,
                                ));
                          },
                          child: TopCategoryItems(
                            menueData: displayMenue.categoryModel[index],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                // this is for the food items templet
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Featured on Super Foodoo",
                      style: ThalliTextStyle.poppins600
                          .copyWith(fontSize: 18, color: PRIMARY),
                    ),
                    const CircularAvatarIcon()
                  ],
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  height: 220,
                  child: FutureBuilder<List<MenuModel>>(
                    future: displayMenue.getFilteredMenueData(
                        filterString:
                            "discount_percentage^g=10&sort=price"), // Call your function here
                    builder: (BuildContext context,
                        AsyncSnapshot<List<MenuModel>> snapshot) {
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
                        return SvgPicture.asset("assets/images/nodata.svg");
                      } else {
                        // If data is fetched successfully, build ListView.builder
                        return ListView.builder(
                          shrinkWrap: true,
                          itemCount: snapshot.data!.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {
                            final menu = snapshot.data![index];
                            return GestureDetector(
                              onTap: () {
                                Get.to(() => FoodDetailsPage(
                                      menuModel: menu,
                                    ));
                              },
                              child: FoodItemTemplate(
                                imageUrl: menu.photo!,
                                name: menu.foodName,
                                price: menu.price,
                                discountPrice: menu.discountPercentage,
                              ),
                            );
                          },
                        );
                      }
                    },
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Popular Food",
                      style: ThalliTextStyle.poppins600
                          .copyWith(fontSize: 18, color: PRIMARY),
                    ),
                    const CircularAvatarIcon()
                  ],
                ),

                // this is for the popular food items
                const SizedBox(
                  height: 10,
                ),

                FutureBuilder<List<MenuModel>>(
                    future: displayMenue.getFilteredMenueData(
                        filterString: "limit=500&sort=count"),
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
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 5,
                                  crossAxisSpacing: 5),
                          itemCount: snapshot.data!.length,
                          itemBuilder: (BuildContext context, int index) {
                            final menu = snapshot.data![index];

                            return PopularFoodItem(
                              menuData: menu,
                            );
                          },
                        );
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

class ThaliHomeNavBar extends StatelessWidget {
  ThaliHomeNavBar({super.key});
  final userDataController = Get.put(UserDataController());
  @override
  Widget build(BuildContext context) {
    userDataController.getUserData();
    return ListTile(
      title: Text(
        "Hi!",
        style:
            ThalliTextStyle.poppins600.copyWith(fontSize: 16, color: PRIMARY),
      ),
      subtitle: Obx(
        () => Text(
          "Welcome To ${userDataController.hotelName}",
          style:
              ThalliTextStyle.poppins400.copyWith(fontSize: 14, color: PRIMARY),
        ),
      ),
      trailing: Transform.scale(
          scale: 0.8, child: Switch(value: true, onChanged: (val) {})),
    );
  }
}

// this is for the top category items

class TopCategoryItems extends StatelessWidget {
  final MenuModel menueData;
  const TopCategoryItems({super.key, required this.menueData});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Container(
            height: 70,
            width: 80,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.08),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: E5E5E575)),
            child: Center(
              child: Image.network(
                menueData.photo!,
                fit: BoxFit.cover,
              ),
            ),
          ),
          // this is for the text items
          const SizedBox(
            height: 10,
          ),
          Text(
            menueData.category.toUpperCase(),
            style: ThalliTextStyle.poppins400
                .copyWith(fontSize: 14, color: PRIMARY),
          )
        ],
      ),
    );
  }
}

// this is for the featured food on chow cafe

class FoodItemTemplate extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String price, discountPrice;

  const FoodItemTemplate(
      {Key? key,
      required this.imageUrl,
      required this.name,
      required this.price,
      required this.discountPrice})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            // Customize size and margin as needed
            width: screenWidth / 1.4,
            height: 170,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                    image: NetworkImage(
                      imageUrl,
                    ),
                    fit: BoxFit.cover)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: FFDD22,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(100),
                        bottomRight: Radius.circular(100)),
                  ),
                  child: Text(
                    "Get Discount Up To $discountPrice %",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            name,
            style: ThalliTextStyle.poppins500.copyWith(fontSize: 16),
          ),
          const SizedBox(
            height: 1,
          ),
          Text(
            "Rs.$price Delivery Fee . 15-30 min",
            style: ThalliTextStyle.poppins400
                .copyWith(fontSize: 14, color: PRIMARY.withOpacity(0.55)),
          )
        ],
      ),
    );
  }
}

// this is for the popular food
class PopularFoodItem extends StatelessWidget {
  final MenuModel menuData;
  final String? isNotLogin;
  const PopularFoodItem({super.key, required this.menuData, this.isNotLogin});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isNotLogin == "Y") {
        } else {
          Get.to(() => FoodDetailsPage(
                menuModel: menuData,
              ));
        }
      },
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.black.withOpacity(0.05)),
        child: Column(
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(image: NetworkImage(menuData.photo!))),
            ),

            Text(
              menuData.foodName.toUpperCase(),
              style: ThalliTextStyle.poppins500
                  .copyWith(fontSize: 14, color: PRIMARY),
            ),
            // this is for the text rixh
            const SizedBox(
              height: 10,
            ),
            RichText(
              text: TextSpan(
                children: <TextSpan>[
                  TextSpan(
                      text: 'Rs ',
                      style: ThalliTextStyle.poppins500.copyWith(
                        fontSize: 15,
                        color: ffc532,
                      )),
                  TextSpan(
                      text: menuData.price,
                      style: ThalliTextStyle.poppins500
                          .copyWith(fontSize: 15, color: PRIMARY)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
