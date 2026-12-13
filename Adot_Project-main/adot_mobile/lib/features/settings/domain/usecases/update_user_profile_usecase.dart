
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/domain/entities/user_entity.dart';
import 'package:adot_mobile/features/settings/domain/repositories/setting_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateUserProfileUseCase extends UseCase<UserEntity, UserParams> {
  SettingRepository repository;
  UpdateUserProfileUseCase(this.repository);
  @override
  Future<Either<Failure, UserEntity>> call(UserParams params) async {
    return await repository.updateUserProfile(params);
  }
}

class UserParams {
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? profileImage;
  DateTime? lastMenstrualCycle;
  DateTime? firstUltraSoundDate;
  int? trimester;
  int? gestationalAge;
  String? email;
  String? bloodType;
  DateTime? dueDate;
  int? score;
  UserParams({
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.profileImage,
    this.lastMenstrualCycle,
    this.firstUltraSoundDate,
    this.trimester,
    this.gestationalAge,
    this.email,
    this.bloodType,
    this.dueDate,
    this.score,
  });
}
