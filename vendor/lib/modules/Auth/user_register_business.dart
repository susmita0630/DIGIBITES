class UserRegisterBusinessModel {
  final String userName;
  final int phoneNumber;
  final String about;
  final String photo;

  UserRegisterBusinessModel(
      {required this.userName,
      required this.phoneNumber,
      required this.about,
      required this.photo});

  Map<String, dynamic> toMap() => {
        "username": userName,
        "phone_number": phoneNumber,
        "about": about,
        "latitude": 40.7128,
        "longitude": 40.0,
        "photo": photo
      };
}
