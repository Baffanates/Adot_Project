import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:dartz/dartz.dart';

class EditAppointmentUsecase extends UseCase<void, AppointmentParams> {
  ReminderRepository repository;
  EditAppointmentUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(AppointmentParams params) =>
      repository.editAppointment(params);
}
