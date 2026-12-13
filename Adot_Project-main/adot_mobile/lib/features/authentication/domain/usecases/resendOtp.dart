import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class ResendOtpUsecase extends UseCase<void, ResendOtpParam> {
  AuthenticationRepository _repository;
  ResendOtpUsecase(this._repository);
  @override
  Future<Either<Failure, void>> call(ResendOtpParam params) =>
      _repository.resendOtp(
          phoneNumber: params.phoneNumber,
          isByEmail: params.isByEmail,
          email: params.email);
}

class ResendOtpParam {
  final String phoneNumber;
  final bool isByEmail;
  final String email;
  const ResendOtpParam(
      {required this.phoneNumber,
      required this.isByEmail,
      required this.email});
}
