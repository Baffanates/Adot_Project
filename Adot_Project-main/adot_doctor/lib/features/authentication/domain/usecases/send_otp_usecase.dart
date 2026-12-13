import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class SendOtpUsecase extends UseCase<void, SendOtpParam> {
  final AuthenticationRepository _repository;

  SendOtpUsecase(this._repository);

  @override
  Future<Either<Failure, dynamic>> call(params) =>
      _repository.sendOtp(email: params.email);
}

class SendOtpParam {
  final String email;

  SendOtpParam({required this.email});
}
