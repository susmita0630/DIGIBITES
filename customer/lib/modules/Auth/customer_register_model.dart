class CustomerRegisterModel {
  final String userName;
  final String email;
  final String password;
  CustomerRegisterModel(
      {required this.email, required this.password, required this.userName});

  Map<String, dynamic> toMap() => {
        "email": email,
        "password": password,
        "username": userName,
      };
}
