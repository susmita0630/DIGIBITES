import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:thali_customer/controllers/NearByController/get_nearby_restaurent.dart';
import 'package:thali_customer/controllers/location/user_location_controller.dart';
import 'package:thali_customer/modules/nearByResaurentModel/near_by_restaurent_model.dart';
import 'package:thali_customer/views/userReviewsPage/display_user_reviews_page.dart';

class NearByApiView extends StatelessWidget {
  NearByApiView({super.key});
  final positionController = Get.put(GetUserLocationController());
  _fetch() async {
    await Get.put(GetUserLocationController()).determinePosition();
  }

  @override
  Widget build(BuildContext context) {
    final nearByController = Get.put(GetNearByRestaurent());
    _fetch();
    return Scaffold(
      appBar: AppBar(title: const Text('Nearby Restaurants')),
      body: Obx(
        () => StreamBuilder<List<NearByRestaurnentModel>>(
          stream: nearByController.fetchApiData(
            positionController.userLat.value,
            positionController.userLong.value,
          ),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            }

            if (snapshot.hasData) {
              final data = snapshot.data!;
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final restaurant = data[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                        () =>
                            UserReviewPage(restaurentName: restaurant.username),
                      );
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      elevation: 4.0,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: SizedBox(
                                width: 80.0,
                                height: 80.0,
                                child: Image.network(
                                  restaurant
                                      .photo[0], // Assuming photo is an array with the first element as the URL
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Center(child: Icon(Icons.error)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    restaurant.username,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(Icons.phone),
                                      const SizedBox(width: 5),
                                      Text(restaurant.phoneNumber),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on),
                                      const SizedBox(width: 5),
                                      Text(
                                        '(${restaurant.latitude}, ${restaurant.longitude})',
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(restaurant.about),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }

            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
