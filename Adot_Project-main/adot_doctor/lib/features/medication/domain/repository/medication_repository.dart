import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/medication/domain/entity/medication_entity.dart';
import 'package:adot_doctor/features/medication/domain/usecase/add_medication_usecase.dart';
import 'package:adot_doctor/features/medication/domain/usecase/get_medication_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class MedicationRepository {
  Future<Either<Failure, List<MedicationEntity>>> getMedications(
      MedicationGetParams params);
  Future<Either<Failure, void>> createMedication(MedicationParams params);
  Future<Either<Failure, void>> editMedication(MedicationParams params);
}
