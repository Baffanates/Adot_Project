import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateChecklistUsecase extends UseCase<void, CheckListParams> {
  ReminderRepository repository;
  UpdateChecklistUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(CheckListParams params) =>
      repository.updateChecklist(params);
}

class CheckListParams {
  final String appointmentId;
  final String checklistItemId;
  final bool completed;

  CheckListParams({
    required this.appointmentId,
    required this.checklistItemId,
    required this.completed,
  });

  @override
  String toString() =>
      'CheckListParams(appointmentId: $appointmentId, checklistItemId: $checklistItemId, completed: $completed)';
}
