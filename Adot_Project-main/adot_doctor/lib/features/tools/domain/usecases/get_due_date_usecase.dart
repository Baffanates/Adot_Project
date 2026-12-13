import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/tools/domain/entities/due_date_calculator_entity.dart';
import 'package:adot_doctor/features/tools/domain/repositories/tools_repository.dart';
import 'package:dartz/dartz.dart';

class GetDueDateUseCase
    implements UseCase<DueDateCalculatorEntity, DueDateParams> {
  final ToolsRepository _dueDateCalculatorRepository;

  GetDueDateUseCase(this._dueDateCalculatorRepository);

  @override
  Future<Either<Failure, DueDateCalculatorEntity>> call(
      DueDateParams params) async {
    return await _dueDateCalculatorRepository.getDueDate(params);
  }
}

class DueDateParams {
  String method;
  DateTime date;
  int? length;
  int? gestationalAge;
  DueDateParams(
      {required this.method,
      required this.date,
      this.length,
      this.gestationalAge});
}
