import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/appointment/domain/entity/all_appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_upcoming_appointment.dart';
import 'package:dartz/dartz.dart';

abstract class AppointmentRepository {
  Future<Either<Failure, void>> createAppointment(AppointmentParams params);
  Future<Either<Failure, void>> editAppointment(AppointmentParams params);
  Future<Either<Failure, void>> deleteAppointment(String id);

  Future<Either<Failure, List<AppointmentEntity>>> getAppointments(GetAppointmentParams params);
  Future<Either<Failure, AllAppointmentEntity>> getAppointmentsInNext30Days();
  Future<Either<Failure, AllAppointmentEntity>> getAllAppointments(GetAppointmentParams params);
  Future<Either<Failure, AppointmentEntity>> getUpcomingAppointment(GetUpcomingAppointmentParams params);
}
