import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:adot_doctor/features/appointment/domain/repository/appointment_repository.dart';

class GetAppointmentUseCase
    implements UseCase<List<AppointmentEntity>, GetAppointmentParams> {
  AppointmentRepository reminderRepository;
  GetAppointmentUseCase(this.reminderRepository);

  @override
  Future<Either<Failure, List<AppointmentEntity>>> call(
          GetAppointmentParams params) =>
      reminderRepository.getAppointments(params);
}

class GetAppointmentParams {
  String patientId;
  String? filter;
  int? pageNumber;
  int? limit;
  GetAppointmentParams({required this.patientId, this.filter, this.pageNumber, this.limit});
}
