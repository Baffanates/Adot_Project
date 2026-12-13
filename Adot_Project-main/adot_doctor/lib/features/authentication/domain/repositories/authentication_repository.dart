import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/authentication/domain/entities/doctor_entity.dart';
import 'package:adot_doctor/features/authentication/domain/entities/hospital_entity.dart';
import 'package:adot_doctor/features/authentication/domain/entities/login_entity.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/change_password_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/doctor_onboarding_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class AuthenticationRepository {
  Future<Either<Failure, LoginEntity>> login({
    required LoginParams loginParams,
  });
  Future<Either<Failure, void>> verifyOtp(
      {required String otp, required String email});
  Future<Either<Failure, void>> resetPassword(
      {required String password, required String email});
  Future<Either<Failure, void>> sendOtp({required String email});

  Future<Either<Failure, void>> doctorOnboarding({
    required DoctorOnboardingParams params,
  });

  Future<Either<Failure, List<HospitalEntity>>> searchHospitals(
      {required String query});
  Future<Either<Failure, HospitalEntity>> addHospital({required String query});
  Future<Either<Failure, void>> changePassword(
      {required ChangePasswordParam param});
  Future<Either<Failure, DoctorEntity>> getUserProfile();
}
