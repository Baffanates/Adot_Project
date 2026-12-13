import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/medication/domain/repository/medication_repository.dart';
import 'package:adot_doctor/features/medication/domain/usecase/add_medication_usecase.dart';
import 'package:dartz/dartz.dart';

class EditMedicationUsecase extends UseCase<void, MedicationParams> {
  MedicationRepository repository;
  EditMedicationUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(MedicationParams params) =>
      repository.editMedication(params);
}
