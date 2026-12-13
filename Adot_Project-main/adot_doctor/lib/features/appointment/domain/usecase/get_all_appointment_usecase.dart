import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/appointment/domain/entity/all_appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:adot_doctor/features/appointment/domain/repository/appointment_repository.dart';

class GetAllAppointmentUseCase
    implements UseCase<AllAppointmentEntity, GetAppointmentParams> {
  AppointmentRepository reminderRepository;
  GetAllAppointmentUseCase(this.reminderRepository);

  @override
  Future<Either<Failure, AllAppointmentEntity>> call(
          GetAppointmentParams params) =>
      reminderRepository.getAllAppointments(params);
}


