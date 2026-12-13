import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

class SendOtpUsecase extends UseCase<void, SendOtpUsecaseParam> {
  final AuthenticationRepository _repository;
  SendOtpUsecase(this._repository);
  @override
  Future<Either<Failure, dynamic>> call(params) => _repository.sendOtp(
      phoneNumber: params.phoneNumber,
      isByEmail: params.isByEmail,
      email: params.email);
}

class SendOtpUsecaseParam extends Equatable {
  const SendOtpUsecaseParam(
      {required this.phoneNumber,
      required this.email,
      required this.isByEmail});
  final String phoneNumber;
  final bool isByEmail;
  final String email;
  @override
  List<Object> get props => [];
}
