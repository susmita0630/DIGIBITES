// ignore_for_file: constant_identifier_names

class Api {
  static const BASE_URL =
      "http://10.10.4.59:3000"; 
  //1.Cmd
  //2.ipconfig
  //3.paste ip

  static const REGISTER_USER = "$BASE_URL/vendor/register";
  static const VERIFY_USER = "$BASE_URL/vendor/verifyemail";
  static const LOGIN_USER = "$BASE_URL/vendor/login";
  static const UPLOAD_IMAGE = "$BASE_URL/vendor/photo";
  static const ADD_PROFILE = "$BASE_URL/vendor/photo_profile";

  static const REGISTER_ADMIN = "$BASE_URL/admin/register";
  static const VERIFY_ADMIN = "$BASE_URL/admin/verifyemail";
  static const LOGIN_ADMIN = "$BASE_URL/admin/login";

  // this is for the menue
  static const CREATE_MENUE = "$BASE_URL/vendor/menu";
  // htis is for the table
  static const VENDOR_TABLE = "$BASE_URL/vendor/table";
  static const VENDOR_Trans = "$BASE_URL/vendor/trans";
  // get the booked table data
  static const VENDOR_BOOKED_TABLE = "$BASE_URL/vendor/book";
  // get the booked table data
  static const VENDORS_ORDERS_DATA = "$BASE_URL/vendor/order";

  static const PAYMENT = "$BASE_URL/vendor/payment";

  static const REVIEW = "$BASE_URL/vendor/review/?sort=id";
  static const ADMIN_LOGIN = "$BASE_URL/admin/login";
  static const ADMIN_APPROVE = "$BASE_URL/admin/approverequest";
}
