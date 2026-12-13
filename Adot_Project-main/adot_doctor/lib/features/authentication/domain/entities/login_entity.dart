class LoginEntity {
  bool isVerified;
  bool profileComplete;
  String token;

  LoginEntity(
      {required this.isVerified,
      required this.profileComplete,
      required this.token});
}
