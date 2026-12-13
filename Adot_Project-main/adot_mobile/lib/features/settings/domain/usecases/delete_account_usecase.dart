import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/domain/repositories/setting_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteAccountUseCase implements UseCase<void, NoParams> {
  SettingRepository settingRepository;
  DeleteAccountUseCase({
    required this.settingRepository,
  });
  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await settingRepository.deleteAccount();
  }
}
