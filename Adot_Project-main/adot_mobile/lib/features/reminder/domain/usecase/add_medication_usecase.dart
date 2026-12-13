import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:dartz/dartz.dart';

class AddMedicationUsecase extends UseCase<void, MedicationParams> {
  ReminderRepository repository;
  AddMedicationUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(MedicationParams params) =>
      repository.createMedication(params);
}

class MedicationParams extends Params {
  String? id;
  String name;
  String type;
  String dosage;
  DateTime time;
  String mealTime;
  String frequency;
  String reminder;
  DateTime startDate;

  MedicationParams(
      {this.id,
      required this.name,
      required this.type,
      required this.dosage,
      required this.time,
      required this.mealTime,
      required this.frequency,
      required this.reminder,
      required this.startDate});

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
      ];
}
