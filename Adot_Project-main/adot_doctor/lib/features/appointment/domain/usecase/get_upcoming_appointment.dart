import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:adot_doctor/features/appointment/domain/repository/appointment_repository.dart';

class GetUpcomingAppointmentUseCase
    implements UseCase<AppointmentEntity, GetUpcomingAppointmentParams> {
  AppointmentRepository reminderRepository;
  GetUpcomingAppointmentUseCase(this.reminderRepository);

  @override
  Future<Either<Failure, AppointmentEntity>> call(
          GetUpcomingAppointmentParams params) =>
      reminderRepository.getUpcomingAppointment(params);
}

class GetUpcomingAppointmentParams {
  GetUpcomingAppointmentParams();
}
