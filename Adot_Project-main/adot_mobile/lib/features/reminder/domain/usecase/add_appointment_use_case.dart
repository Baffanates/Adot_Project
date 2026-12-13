import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/entity/checklist_item_entity.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:dartz/dartz.dart';

class AddAppointmentUsecase extends UseCase<void, AppointmentParams> {
  ReminderRepository repository;
  AddAppointmentUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(AppointmentParams params) =>
      repository.createAppointment(params);
}

class AppointmentParams extends Params {
  String? id;
  String title;
  String description;
  DateTime date;
  DateTime time;
  String frequency;
  String reminder;
  List<ChecklistItemEntity> checklist;

  AppointmentParams(
      {this.id,
      required this.title,
      required this.description,
      required this.date,
      required this.time,
      required this.frequency,
      required this.reminder,
      required this.checklist});

  @override
  List<Object?> get props => [title, description, date, time];
}
