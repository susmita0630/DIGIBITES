import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

import 'package:thali_customer/const/thaali_appbar.dart';
import 'package:thali_customer/controllers/userController/user_controller.dart';

import '../../controllers/userReviewControler/user_reviews_controller.dart';
import '../../modules/userReviewModel/display_user_review_model.dart';

class DisplayMyReviews extends StatelessWidget {
  DisplayMyReviews({super.key});
  final reviewController = Get.put(UserReviewsController());
  final userDataController = Get.find<UserDataController>();
  @override
  Widget build(BuildContext context) {
    userDataController.getUserProfileData();
    return Scaffold(
      appBar: thaaliCustomeAppBar(title: "MyReviews"),
      body: Obx(
        () => userDataController.userProfileData.isEmpty
            ? Center(child: Text("No Profile Data"))
            : StreamBuilder<List<UserHotelReviewModel>>(
                stream: reviewController.fetchMyData(
                  userDataController.userProfileData.first.username,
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
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 20,
                          ),
                          child: ListTile(
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  restaurant.rUsername,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                RatingBar.builder(
                                  initialRating: double.parse(
                                    restaurant.rating,
                                  ),
                                  minRating: 1,
                                  direction: Axis.horizontal,
                                  allowHalfRating: true,
                                  itemSize: 20,
                                  itemCount: 5,
                                  itemPadding: const EdgeInsets.symmetric(
                                    horizontal: 4.0,
                                  ),
                                  itemBuilder: (context, _) => const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                  ),
                                  onRatingUpdate: (rating) {},
                                ),
                                const SizedBox(height: 5),
                                Text(restaurant.review),
                                const SizedBox(height: 5),
                                Text(
                                  'Timestamp: ${restaurant.reviewTime}',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                reviewController.deleteMyreview(
                                  restaurant.rUsername,
                                );
                              },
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

class Review {
  final String userName;
  final double rating;
  final String reviewText;
  final String timestamp;

  Review({
    required this.userName,
    required this.rating,
    required this.reviewText,
    required this.timestamp,
  });
}

class ReviewItem extends StatelessWidget {
  final Review review;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  ReviewItem({
    required this.review,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: ListTile(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              review.userName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              'Rating: ${review.rating}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 5),
            Text(review.reviewText),
            const SizedBox(height: 5),
            Text(
              'Timestamp: ${review.timestamp}',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
            IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}
