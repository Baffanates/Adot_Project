import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class VerifyOtpUsecase extends UseCase<void, VerifyOtpUsecaesParam> {
  final AuthenticationRepository _repository;

  VerifyOtpUsecase(this._repository);

  @override
  Future<Either<Failure, dynamic>> call(params) =>
      _repository.verifyOtp(email: params.email, otp: params.otp);
}

class VerifyOtpUsecaesParam {
  final String email;
  final String otp;

  VerifyOtpUsecaesParam({required this.email, required this.otp});
}
