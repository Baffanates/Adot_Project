import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/authentication/data/data_sources/authentication_remote_data_source.dart';
import 'package:adot_doctor/features/authentication/data/models/login_model.dart';
import 'package:adot_doctor/features/authentication/domain/entities/doctor_entity.dart';
import 'package:adot_doctor/features/authentication/domain/entities/hospital_entity.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/change_password_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/doctor_onboarding_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:dartz/dartz.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  AuthenticationRemoteDataSource authenticationRemoteDataSource;
  NetworkInfo networkInfo;
  AuthenticationRepositoryImpl({
    required this.authenticationRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, LoginModel>> login({
    required LoginParams loginParams,
  }) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      final response =
          await authenticationRemoteDataSource.login(loginParams: loginParams);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, void>> resetPassword(
      {required String password, required String email}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await authenticationRemoteDataSource.resetPassword(
          email: email, password: password);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> sendOtp({required String email}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await authenticationRemoteDataSource.sendOtp(email: email);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> verifyOtp(
      {required String otp, required String email}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await authenticationRemoteDataSource.verifyOtp(
          email: email, otp: otp);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> doctorOnboarding(
      {required DoctorOnboardingParams params}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      print("ka");
      final result =
          await authenticationRemoteDataSource.doctorOnboarding(params: params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<HospitalEntity>>> searchHospitals(
      {required String query}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result =
          await authenticationRemoteDataSource.searchHospitals(query: query);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, HospitalEntity>> addHospital(
      {required String query}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result =
          await authenticationRemoteDataSource.addHospital(query: query);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> changePassword(
      {required ChangePasswordParam param}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result =
          await authenticationRemoteDataSource.changePassword(param: param);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, DoctorEntity>> getUserProfile() async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await authenticationRemoteDataSource.getUserProfile();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
