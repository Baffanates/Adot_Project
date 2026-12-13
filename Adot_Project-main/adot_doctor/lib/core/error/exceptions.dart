class ServerException implements Exception {
  String errorMessage;
  ServerException({this.errorMessage = 'Server Error'});
}

class UserAlreadyRegisteredException implements Exception {
  String errorMessage;
  UserAlreadyRegisteredException({this.errorMessage = 'User already registered'});
}
