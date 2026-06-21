// ignore_for_file: constant_identifier_names

class Api {
  static const BASE_URL = "http://10.10.4.59:3000";

  static const REGISTER_USER = "$BASE_URL/customer/register";
  static const VERIFY_USER = "$BASE_URL/customer/verifyemail";
  static const LOGIN_USER = "$BASE_URL/customer/login";
  static const UPLOAD_IMAGE = "$BASE_URL/customer/photo";
  static const ADD_PROFILE = "$BASE_URL/customer/photo";

  static const REGISTER_ADMIN = "$BASE_URL/admin/register";
  static const VERIFY_ADMIN = "$BASE_URL/admin/verifyemail";
  static const LOGIN_ADMIN = "$BASE_URL/admin/login";

  // this is for the menue
  static const CREATE_MENUE = "$BASE_URL/customer/menu";
  // htis is for the table
  static const BOOK_TABLE = "$BASE_URL/customer/book";

  // this is for the menue
  static const DISPLAY_MENUE = "$BASE_URL/customer/menu";
  static const DISPLAY_MENUE_WITHOUT_LOGIN = "$BASE_URL/customer/menu_db";
  static const CATEGORY = "$BASE_URL/customer/common/menu";

  // this is for the orders api
  static const ORDERS = "$BASE_URL/customer/order";
  // this is for the payment
  static const PAYMENT = "$BASE_URL/customer/payment";

  // this is for the rating
  static const REVIEW = "$BASE_URL/customer/review";
  // this is for the bill printing
  static const BILL = "$BASE_URL/customer/bill";

  // this is for the user profile
  static const USER_PROFILE = "$BASE_URL/customer/profile";
  // this is for the user profile photo update
  static const UPDATE_USER_PROFILE_PHOTO = "$BASE_URL/customer/profile/photo";
  // thi is for the  nearby data
  static const GET_NEARBY = "$BASE_URL/customer/nearby";
  // Khati API
  static const GET_PID = "$BASE_URL/create-pidx";

  static const VENDOR_TABLE = "$BASE_URL/vendor/table";
}
