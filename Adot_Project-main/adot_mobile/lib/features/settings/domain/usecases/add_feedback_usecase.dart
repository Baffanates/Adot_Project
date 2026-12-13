import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/domain/repositories/setting_repository.dart';
import 'package:dartz/dartz.dart';

class AddFeedbackUsecase extends UseCase<void, FeedbackParam> {
  SettingRepository settingRepository;
  AddFeedbackUsecase(this.settingRepository);
  @override
  Future<Either<Failure, void>> call(FeedbackParam params) =>
      settingRepository.addFeedback(params);
}

class FeedbackParam {
  String feedback;
  double rating;
  FeedbackParam({required this.feedback, required this.rating});
}
