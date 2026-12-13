import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/entity/appointment_entity.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:dartz/dartz.dart';

class GetAppointmentUseCase implements UseCase<List<AppointmentEntity>, void> {
  ReminderRepository reminderRepository;
  GetAppointmentUseCase(this.reminderRepository);

  @override
  Future<Either<Failure, List<AppointmentEntity>>> call(void params) =>
      reminderRepository.getAppointments();
}
