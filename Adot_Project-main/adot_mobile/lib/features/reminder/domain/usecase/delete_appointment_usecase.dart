import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';

import 'package:dartz/dartz.dart';

class DeleteAppointmentUsecase extends UseCase<void, DeleteAppointmentParam> {
  ReminderRepository repository;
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
