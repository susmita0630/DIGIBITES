import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/controllers/reviewController/user_review_controller.dart';

class UserReviewPage extends StatelessWidget {
  const UserReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final reviewController = Get.put(UserReviewController());
    reviewController.getReviews();
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Review'),
      ),
      body: Padding(
        padding: pagesPadding,
        child: Obx(
          () => ListView.builder(
            itemCount: reviewController.userReviwsData.length,
            itemBuilder: (BuildContext context, int index) {
              return UserReview(
                userName: reviewController.userReviwsData[index].cUsername,
                rating:
                    double.parse(reviewController.userReviwsData[index].rating),
                reviewText: reviewController.userReviwsData[index].review,
                timestamp: reviewController.userReviwsData[index].timeStamp,
              );
            },
          ),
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
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                  ),
                  Text(
                    ' $userName',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      for (int i = 0; i < rating.toInt(); i++)
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 5),
                      Text(
                        rating.toStringAsFixed(1),
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    reviewText,
                    style: const TextStyle(fontSize: 16),
                  ),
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
