import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:dartz/dartz.dart';

class EditMedicationUsecase extends UseCase<void, MedicationParams> {
  ReminderRepository repository;
  EditMedicationUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(MedicationParams params) =>
      repository.editMedication(params);
}
