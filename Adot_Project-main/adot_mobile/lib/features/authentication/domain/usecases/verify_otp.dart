import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class VerifyOtpUsecase extends UseCase<void, VerifyOtpUsecaseParam> {
  AuthenticationRepository _repository;
  VerifyOtpUsecase(this._repository);

  @override
  Future<Either<Failure, void>> call(params) => _repository.verifyOtp(
      phoneNumber: params.phoneNumber,
      otp: params.otp,
      prevPage: params.prevPage,
      email: params.email,
      isByEmail: params.isByEmail);
}

class VerifyOtpUsecaseParam {
  final String phoneNumber;
  final String otp;
  final String prevPage;
  final String email;
  final bool isByEmail;
  VerifyOtpUsecaseParam(
      {required this.phoneNumber,
      required this.otp,
      required this.prevPage,
      required this.email,
      required this.isByEmail});
}
