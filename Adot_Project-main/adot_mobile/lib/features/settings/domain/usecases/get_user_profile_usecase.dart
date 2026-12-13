import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/domain/entities/user_entity.dart';
import 'package:adot_mobile/features/settings/domain/repositories/setting_repository.dart';
import 'package:dartz/dartz.dart';

class GetUserProfileUseCase extends UseCase<UserEntity, NoParams> {
  final SettingRepository repository;

  GetUserProfileUseCase({required this.repository});

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) async {
    return await repository.getUserProfile();
  }
}