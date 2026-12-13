

import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/appointment/domain/repository/appointment_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteAppointmentUsecase extends UseCase<void, DeleteAppointmentParam> {
  AppointmentRepository repository;
  DeleteAppointmentUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteAppointmentParam params) =>
      repository.deleteAppointment(params.id);
}

class DeleteAppointmentParam extends Params {
  final String id;
  DeleteAppointmentParam({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [];
}
