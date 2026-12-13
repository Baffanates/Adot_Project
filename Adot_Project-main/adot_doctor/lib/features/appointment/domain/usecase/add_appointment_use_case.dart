import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/appointment/domain/entity/checklist_item_entity.dart';
import 'package:adot_doctor/features/appointment/domain/repository/appointment_repository.dart';

import 'package:dartz/dartz.dart';

class AddAppointmentUsecase extends UseCase<void, AppointmentParams> {
  AppointmentRepository repository;
  AddAppointmentUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(AppointmentParams params) =>
      repository.createAppointment(params);
}

class AppointmentParams extends Params {
  String? id;
  String patientId;
  String title;
  String description;
  DateTime date;
  DateTime time;
  String frequency;
  String reminder;
  List<ChecklistItemEntity> checklist;
  DateTime endDate;

  AppointmentParams({
    this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.frequency,
    required this.reminder,
    required this.checklist,
    required this.endDate,
    required this.patientId
  });

  @override
  List<Object?> get props => [title, description, date, time];
}
