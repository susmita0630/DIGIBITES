import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/controllers/userReviewControler/user_reviews_controller.dart';
import 'package:thali_customer/modules/userReviewModel/display_user_review_model.dart';
import 'package:thali_customer/views/NearByRestaurent/see_restaurent_menue.dart';
import 'package:thali_customer/views/NearByRestaurent/see_restaurent_not_login_table.dart';
import 'package:thali_customer/widget/button_widget.dart';

import '../../const/app_const.dart';

class UserReviewPage extends StatelessWidget {
  final String restaurentName;
  UserReviewPage({super.key, required this.restaurentName});

  @override
  Widget build(BuildContext context) {
    final reviewController = Get.put(UserReviewsController());
    return Scaffold(
      appBar: AppBar(title: const Text('User Review')),
      body: Padding(
        padding: pagesPadding,
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<List<UserHotelReviewModel>>(
                stream: reviewController.fetchApiData(restaurentName),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  }

                  if (snapshot.hasData) {
                    final data = snapshot.data!;
                    if (data.isEmpty) {
                      return Center(
                        child: Text(
                          "No Review Till Now",
                          style: ThalliTextStyle.poppins500.copyWith(
                            fontSize: 15,
                          ),
                        ),
                      );
                    }
                  }
                  if (snapshot.hasData) {
                    final data = snapshot.data!;
                    return ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final restaurant = data[index];

                        return UserReview(
                          userName: restaurant.cUsername,
                          rating: double.parse(restaurant.rating),
                          reviewText: restaurant.review,
                          timestamp: restaurant.reviewTime,
                        );
                      },
                    );
                  }

                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: CustomeButton(
                    buttonTitle: "See Menue",
                    onTap: () {
                      Get.to(
                        () => SeeNotLoginRestaurentMenue(
                          restUserName: restaurentName,
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: CustomeButton(
                    buttonColors: Colors.green,
                    buttonTitle: "Book Table ",
                    onTap: () {
                      Get.to(
                        () => SeeRestaurentNotLoginTable(
                          restUserName: restaurentName,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class UserReview extends StatelessWidget {
  final String userName;
  final double rating;
  final String reviewText;
  final String timestamp;

  const UserReview({
    super.key,
    required this.userName,
    required this.rating,
    required this.reviewText,
    required this.timestamp,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey[200],
              child: Text(userName[0].toUpperCase()),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reviewed by:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Text(
                    ' $userName',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      for (int i = 0; i < rating.toInt(); i++)
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                      if (rating.toStringAsFixed(1) !=
                          rating.toInt().toString())
                        const Icon(
                          Icons.star_half,
                          color: Colors.amber,
                          size: 20,
                        ),
                      const SizedBox(width: 5),
                      Text(
                        rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(reviewText, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 10),
                  Text(
                    timestamp,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
