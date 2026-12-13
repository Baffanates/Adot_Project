import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/domain/repositories/setting_repository.dart';
import 'package:dartz/dartz.dart';

class LogoutAccountUseCase implements UseCase<void, NoParams> {
  SettingRepository settingRepository;
  LogoutAccountUseCase({
    required this.settingRepository,
  });
  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await settingRepository.logout();
  }
}
