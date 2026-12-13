import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteMedicationUsecase extends UseCase<void, DeleteMedicationParam> {
  ReminderRepository repository;
  DeleteMedicationUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteMedicationParam params) =>
      repository.deleteMedication(params.id);
}

class DeleteMedicationParam extends Params {
  String id;
  DeleteMedicationParam({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];
}
