import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/medication/domain/entity/medication_entity.dart';
import 'package:adot_doctor/features/medication/domain/repository/medication_repository.dart';
import 'package:dartz/dartz.dart';

class GetMedicationsUseCase
    implements UseCase<List<MedicationEntity>, MedicationGetParams> {
  MedicationRepository medicationRepository;
  GetMedicationsUseCase(this.medicationRepository);

  @override
  Future<Either<Failure, List<MedicationEntity>>> call(
          MedicationGetParams params) =>
      medicationRepository.getMedications(params);
}

class MedicationGetParams {
  String query;
  String patientId;
  String? mealFilter;
  String? statusFilter;
  String? frequencyFilter;
  MedicationGetParams(
    this.query,
    this.patientId,{
      this.mealFilter,
      this.statusFilter,
      this.frequencyFilter
    }
  );
}
