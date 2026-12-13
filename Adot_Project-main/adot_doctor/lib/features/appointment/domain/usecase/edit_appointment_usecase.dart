import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/repository/appointment_repository.dart';

import 'package:dartz/dartz.dart';

class EditAppointmentUsecase extends UseCase<void, AppointmentParams> {
  AppointmentRepository repository;
  EditAppointmentUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(AppointmentParams params) =>
      repository.editAppointment(params);
}
