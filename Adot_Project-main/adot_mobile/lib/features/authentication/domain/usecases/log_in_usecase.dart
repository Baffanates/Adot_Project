import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/authentication/domain/entities/log_in_entity.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class LogInUseCase extends UseCase<LoginEntity, LoginParams> {
  final AuthenticationRepository authenticationRepository;

  LogInUseCase({
    required this.authenticationRepository,
  });

  @override
  Future<Either<Failure, LoginEntity>> call(LoginParams params) async {
    return authenticationRepository.login(loginParams: params);
  }
}

class LoginParams {
  String password;
  String phoneNumber;
  String email;
  bool isByEmail;

  LoginParams(
      {required this.password,
      required this.phoneNumber,
      required this.email,
      required this.isByEmail});
}
