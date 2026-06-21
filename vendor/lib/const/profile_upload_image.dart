// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:thali_vendor/const/app_const.dart';

import '../services/local_storage_services.dart';
import 'api_const.dart';

class UploadImageProfile {
  Future<List<String>> uploadImages(
      {required List<XFile> files, required String userName}) async {
    SmartDialog.showLoading();
    try {
      var request = http.MultipartRequest('POST', Uri.parse(Api.ADD_PROFILE));

      for (var file in files) {
        request.files.add(await http.MultipartFile.fromPath(
          'image', // Use array notation to indicate multiple files
          file.path,
          contentType: MediaType('image', path.extension(file.path)),
        ));
      }

      request.fields['username'] = userName;

      final token = await LocalStorageServices().getUserToken();

      request.headers['Cookie'] = 'access_token=$token';

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      printData(response.statusCode.toString());
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        List<String> uploadedUrls = [];
        for (var item in data) {
          uploadedUrls.add(item.toString());
        }
        SmartDialog.dismiss();
        return uploadedUrls;
      } else {
        SmartDialog.dismiss();
        printData('Failed to upload images. Error: ${response.reasonPhrase}');
        return ["Failed to upload images. Error: ${response.reasonPhrase}"];
      }
    } catch (e) {
      SmartDialog.dismiss();
      printData('Exception uploading images: $e');
      return ["Exception uploading images: $e"];
    }
  }
}
