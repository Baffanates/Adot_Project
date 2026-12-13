import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class ResetPasswordUsecase extends UseCase<void, ResetPasswordParam> {
  final AuthenticationRepository _repository;

  ResetPasswordUsecase(this._repository);

  @override
  Future<Either<Failure, dynamic>> call(params) =>
      _repository.resetPassword(email: params.email, password: params.password);
}

class ResetPasswordParam {
  final String email;
  final String password;

  ResetPasswordParam({required this.email, required this.password});
}
