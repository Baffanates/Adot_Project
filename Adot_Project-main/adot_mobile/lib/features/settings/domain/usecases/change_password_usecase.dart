import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/domain/repositories/setting_repository.dart';
import 'package:dartz/dartz.dart';

class ChangePasswordUseCase implements UseCase<void, ChangePasswordParams> {
  SettingRepository settingRepository;
  ChangePasswordUseCase({
    required this.settingRepository,
  });

  @override
  Future<Either<Failure, void>> call(ChangePasswordParams params) async {
    return await settingRepository.changePasswrd(params);
  }
}

class ChangePasswordParams {
  String oldPassword;
  String newPassword;

  ChangePasswordParams({
    required this.oldPassword,
    required this.newPassword,
  });
}
