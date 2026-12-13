import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/settings/domain/entities/user_entity.dart';
import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/update_user_profile_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class SettingRepository {
  Future<Either<Failure, UserEntity>> getUserProfile();
  Future<Either<Failure, UserEntity>> updateUserProfile(UserParams user);
  Future<Either<Failure, void>> changePasswrd(ChangePasswordParams params);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, void>> deleteAccount();
  Future<Either<Failure, void>> addFeedback(FeedbackParam params);
}
