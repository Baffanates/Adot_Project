import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/reset_password_usecase.dart';
import 'package:dartz/dartz.dart';

class ChangePasswordUsecase extends UseCase<void, ChangePasswordParam> {
  final AuthenticationRepository _repository;

  ChangePasswordUsecase(this._repository);

  @override
  Future<Either<Failure, dynamic>> call(ChangePasswordParam params) =>
      _repository.changePassword(param: params);
}

class ChangePasswordParam {
  final String email;
  final String password;
  final String token;

  ChangePasswordParam(
      {required this.email, required this.password, required this.token});
}
