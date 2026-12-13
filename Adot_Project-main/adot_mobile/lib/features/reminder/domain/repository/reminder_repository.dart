import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/entity/appointment_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/update_checklist_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class ReminderRepository {
  Future<Either<Failure, void>> createAppointment(AppointmentParams params);
  Future<Either<Failure, void>> editAppointment(AppointmentParams params);
  Future<Either<Failure, void>> deleteAppointment(String id);

  Future<Either<Failure, void>> createMedication(MedicationParams params);
  Future<Either<Failure, void>> editMedication(MedicationParams params);
  Future<Either<Failure, void>> deleteMedication(String id);
  Future<Either<Failure, List<AppointmentEntity>>> getAppointments();
  Future<Either<Failure, List<MedicationEntity>>> getMedications();
  Future<Either<Failure, void>> updateChecklist(CheckListParams params);
}
