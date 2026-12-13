import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class ResetPasswordUsecase extends UseCase<void, ResetPasswordUsecaseParam> {
  AuthenticationRepository _repository;
  ResetPasswordUsecase(this._repository);
  @override
  Future<Either<Failure, dynamic>> call(params) => _repository.resetPassword(
      password: params.password,
      phoneNumber: params.phoneNumber,
      email: params.email,
      isByEmail: params.isByEmail);
}

class ResetPasswordUsecaseParam {
  final String password;
  final String phoneNumber;
  final String email;
  final bool isByEmail;
  ResetPasswordUsecaseParam(
      {required this.password,
      required this.phoneNumber,
      required this.email,
      required this.isByEmail});
}
