class SignUpParams {
  String firstName;
  String lastName;
  String password;
  String? email;
  String phoneNumber;

  SignUpParams({
    required this.firstName,
    required this.lastName,
    required this.password,
    this.email,
    required this.phoneNumber,
  });
}


