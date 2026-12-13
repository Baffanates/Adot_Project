import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:dartz/dartz.dart';

class GetMedicationsUseCase implements UseCase<List<MedicationEntity>, void> {
  ReminderRepository reminderRepository;
  GetMedicationsUseCase(this.reminderRepository);

  @override
  Future<Either<Failure, List<MedicationEntity>>> call(void params) =>
      reminderRepository.getMedications();
}
