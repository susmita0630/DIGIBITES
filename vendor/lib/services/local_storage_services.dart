import 'package:shared_preferences/shared_preferences.dart';
import 'package:thali_vendor/const/app_const.dart';

class LocalStorageServices {
  Future<void> storeUserToken({required String token}) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    try {
      pref.setString("Token", token);
    } catch (e) {
      printData(e.toString());
    }
  }

  Future<String> getUserToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    try {
      return pref.getString("Token") ?? "";
    } catch (e) {
      printData(e.toString());
    }
    return "";
  }

  Future<void> saveLoginStatus({required bool isLogin}) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    try {
      pref.setBool("isLogin", isLogin);
    } catch (e) {
      printData(e.toString());
    }
  }

  Future<bool> getLoginStatus() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    try {
      return pref.getBool("isLogin") ?? false;
    } catch (e) {
      printData(e.toString());
    }
    return false;
  }

  // save onboarding Status
  Future<void> saveOnboarding() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    try {
      pref.setBool("onBoardingStaus", true);
    } catch (e) {
      printData(e.toString());
    }
  }

  // get the onboarding status
  Future<bool> getOnboardingStauts() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    try {
      return pref.getBool("onBoardingStaus") ?? false;
    } catch (e) {
      printData(e.toString());
    }
    return false;
  }
}
