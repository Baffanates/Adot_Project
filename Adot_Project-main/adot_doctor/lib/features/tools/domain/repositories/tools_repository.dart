import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/tools/domain/entities/due_date_calculator_entity.dart';
import 'package:adot_doctor/features/tools/domain/entities/reference_entity.dart';
import 'package:adot_doctor/features/tools/domain/usecases/get_due_date_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class ToolsRepository {
  Future<Either<Failure, DueDateCalculatorEntity>> getDueDate(DueDateParams params );
  Future<Either<Failure, List<ReferenceEntity>>> getReferences();
}
