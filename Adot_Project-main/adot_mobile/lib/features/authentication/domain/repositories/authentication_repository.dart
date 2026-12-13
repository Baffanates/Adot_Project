import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/features/authentication/domain/entities/log_in_entity.dart';
import 'package:adot_mobile/features/authentication/domain/entities/additional_vitals_entity.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class AuthenticationRepository {
  Future<Either<Failure, void>> signUp({
    required SignUpParams signUpParams,
  });
  Future<Either<Failure, void>> verifyOtp(
      {required String phoneNumber,
      required String otp,
      required prevPage,
      required String email,
      required bool isByEmail});

  Future<Either<Failure, void>> resendOtp(
      {required String phoneNumber,
      required bool isByEmail,
      required String email});
  Future<Either<Failure, LoginEntity>> login({
    required LoginParams loginParams,
  });

  Future<Either<Failure, AdditionalVitalsEntity>> sendAdditionalVitals({
    required AdditionalVitalsParams additionalVitalsParams,
  });
  Future<Either<Failure, void>> resetPassword(
      {required String password,
      required String phoneNumber,
      required String email,
      required bool isByEmail});
  Future<Either<Failure, void>> sendOtp(
      {required String phoneNumber,
      required bool isByEmail,
      required String email});
}
