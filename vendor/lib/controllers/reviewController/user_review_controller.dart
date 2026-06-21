import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:thali_vendor/const/api_const.dart';
import 'package:thali_vendor/const/message_const.dart';
import 'package:thali_vendor/services/local_storage_services.dart';
import 'package:http/http.dart' as http;

import '../../modules/review/user_review_model.dart';

class UserReviewController extends GetxController {
  var userReviwsData = <UserReviewModel>[].obs;
  Future<void> getReviews() async {
    SmartDialog.showLoading();
    try {
      final token = await LocalStorageServices().getUserToken();
      final response = await http.get(
        Uri.parse(Api.REVIEW),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': 'access_token=$token'
        },
      );
      // final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        final userReviewModel = userReviewModelFromJson(response.body);
        userReviwsData.value = userReviewModel;
      }
      SmartDialog.dismiss();
    } catch (e) {
      SmartDialog.dismiss();
      showMesssage(message: e.toString());
    }
  }
}
