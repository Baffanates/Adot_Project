import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/medication/domain/repository/medication_repository.dart';
import 'package:dartz/dartz.dart';

class AddMedicationUsecase extends UseCase<void, MedicationParams> {
  MedicationRepository repository;
  AddMedicationUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(MedicationParams params) =>
      repository.createMedication(params);
}

class MedicationParams extends Params {
  String patientId;
  String? id;
  String name;
  String type;
  String dosage;
  DateTime time;
  String mealTime;
  String frequency;
  String reminder;
  DateTime startDate;
  DateTime endDate;

  MedicationParams(
      {required this.patientId,
      this.id,
      required this.name,
      required this.type,
      required this.dosage,
      required this.time,
      required this.mealTime,
      required this.frequency,
      required this.reminder,
      required this.startDate,
      required this.endDate});

  @override
  List<Object?> get props => [
        name,
        type,
        dosage,
        time,
        mealTime,
        frequency,
        reminder,
        startDate,
        patientId,
        endDate
      ];
}
