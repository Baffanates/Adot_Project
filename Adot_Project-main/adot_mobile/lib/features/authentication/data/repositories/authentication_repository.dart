import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/features/authentication/data/data_sources/authentication_remote_data_source.dart';
import 'package:adot_mobile/features/authentication/domain/entities/log_in_entity.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/entities/additional_vitals_entity.dart';
import 'package:adot_mobile/features/authentication/domain/entities/log_in_entity.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:dartz/dartz.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  AuthenticationRemoteDataSource authenticationRemoteDataSource;
  NetworkInfo networkInfo;
  AuthenticationRepositoryImpl({
    required this.authenticationRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, void>> signUp({
    required SignUpParams signUpParams,
  }) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      await authenticationRemoteDataSource.signUp(
        signUpParams: signUpParams,
      );
      return Right(null);
    } on UserAlreadyRegisteredException catch (e) {
      return Left(UserAlreadyRegisteredFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> verifyOtp(
      {required String phoneNumber,
      required String otp,
      required String email,
      required bool isByEmail,
      required prevPage}) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      await authenticationRemoteDataSource.verifyOtp(
          isByEmail: isByEmail,
          email: email,
          phoneNumber: phoneNumber,
          otp: otp,
          prevPage: prevPage);

      return Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, LoginEntity>> login({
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

  @override
  Future<Either<Failure, void>> resendOtp(
      {required String phoneNumber,
      required bool isByEmail,
      required String email}) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      await authenticationRemoteDataSource.resendOtp(
          phoneNumber: phoneNumber, isByEmail: isByEmail, email: email);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, AdditionalVitalsEntity>> sendAdditionalVitals(
      {required AdditionalVitalsParams additionalVitalsParams}) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      final response = await authenticationRemoteDataSource
          .sendAdditionalVitals(additionalVitalsParams: additionalVitalsParams);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword(
      {required String password,
      required String phoneNumber,
      required String email,
      required bool isByEmail}) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      await authenticationRemoteDataSource.resetPassword(
        phoneNumber: phoneNumber,
        password: password,
        email: email,
        isByEmail: isByEmail,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> sendOtp(
      {required String phoneNumber,
      required String email,
      required bool isByEmail}) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      await authenticationRemoteDataSource.sendOtp(
          phoneNumber: phoneNumber, email: email, isByEmail: isByEmail);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
