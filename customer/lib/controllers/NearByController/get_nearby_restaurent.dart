import 'dart:convert';

import 'package:get/get.dart';
import 'package:thali_customer/const/api_const.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/message_const.dart';
import 'package:thali_customer/controllers/location/user_location_controller.dart';
import 'package:thali_customer/modules/nearByResaurentModel/near_by_restaurent_model.dart';
import 'package:http/http.dart' as http;

class GetNearByRestaurent extends GetxController {
  final locationController = Get.put(GetUserLocationController());

  Stream<List<NearByRestaurnentModel>> fetchApiData(
      double lat, double long) async* {
    try {
      final response = await http.post(Uri.parse(Api.GET_NEARBY),
          headers: {
            'Content-Type': 'application/json',
          },
          body:
              jsonEncode({"longitude": long, "latitude": lat, "radius": 500}));

      if (response.statusCode == 200) {
        final nearByRestaurnentModel =
            nearByRestaurnentModelFromJson(response.body);
        yield nearByRestaurnentModel;
      }
    } catch (e) {
      printData(e.toString());
      showMesssage(message: e.toString());
    }
  }
}
