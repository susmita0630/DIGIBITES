class UserRegisterModel {
  final String userName;
  final String password;
  final String email;
  final int phoneNumber;
  final String about;
  final String photo;
  final double lat;
  final double long;
  final String? warcode;

  UserRegisterModel(
      {required this.userName,
      required this.password,
      required this.email,
      required this.phoneNumber,
      required this.about,
      required this.lat,
      required this.long,
      required this.photo,
      this.warcode});

  Map<String, dynamic> toMap() => {
        "email": email,
        "password": password,
        "photo": [photo],
        "longitude": long,
        "latitude": lat,
        "username": userName,
        "phone_number": phoneNumber,
        "about": about,
      };
  Map<String, dynamic> toAdminMap() => {
        "email": email,
        "password": password,
        "photo": [photo],
        "longitude": long,
        "latitude": lat,
        "username": userName,
        "phone_number": phoneNumber,
        "about": about,
        "warcode": "aashishbro"
      };
}
