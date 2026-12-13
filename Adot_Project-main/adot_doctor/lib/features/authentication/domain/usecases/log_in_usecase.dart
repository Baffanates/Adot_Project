import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/entities/login_entity.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class LogInUseCase extends UseCase<void, LoginParams> {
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
  String email;

  LoginParams({
    required this.password,
    required this.email,
  });
}
