import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/settings/data/data_sources/setting_local_data_source.dart';
import 'package:adot_mobile/features/settings/data/data_sources/setting_remote_data_source.dart';
import 'package:adot_mobile/features/settings/data/models/user_model.dart';
import 'package:adot_mobile/features/settings/domain/repositories/setting_repository.dart';
import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/update_user_profile_usecase.dart';
import 'package:dartz/dartz.dart';

class SettingRepositoryImpl implements SettingRepository {
  SettingRemoteDataSource settingRemoteDataSource;
  SettingLocalDataSource settingLocalDataSource;
  NetworkInfo networkInfo;
  SettingRepositoryImpl(
      {required this.settingRemoteDataSource,
      required this.settingLocalDataSource,
      required this.networkInfo});
  @override
  Future<Either<Failure, UserModel>> getUserProfile() async {
    try {
      UserModel userProfile;
      if (await networkInfo.isConnected) {
        userProfile = await settingRemoteDataSource.getUserProfile();
        await settingLocalDataSource.addUserProfile(model: userProfile);
      } else {
        userProfile = await settingLocalDataSource.getUserProfile();
      }
      return Right(userProfile);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateUserProfile(UserParams user) async {
    try {
      if (await networkInfo.isConnected == false) {
        return Left(NetworkFailure());
      }
      final response =
          await settingRemoteDataSource.updateUserProfile(UserModel(
        bloodType: user.bloodType,
        dueDate: user.dueDate,
        email: user.email,
        firstName: user.firstName,
        lastName: user.lastName,
        lastMenstrualCycle: user.lastMenstrualCycle,
        firstUltraSoundDate: user.firstUltraSoundDate,
        phoneNumber: user.phoneNumber,
        profileImage: user.profileImage,
        trimester: user.trimester,
        gestationalAge: user.gestationalAge,
        score: user.score,
      ));
      await settingLocalDataSource.addUserProfile(model: response);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> changePasswrd(
      ChangePasswordParams params) async {
    try {
      final response = await settingRemoteDataSource.changePassword(params);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      await settingLocalDataSource.deleteUserProfile();
      final response = await settingRemoteDataSource.deleteAccount();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await settingLocalDataSource.deleteUserProfile();
      final response = await settingRemoteDataSource.logout();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addFeedback(FeedbackParam params) async {
    try {
      final response = await settingRemoteDataSource.addFeedback(params);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
