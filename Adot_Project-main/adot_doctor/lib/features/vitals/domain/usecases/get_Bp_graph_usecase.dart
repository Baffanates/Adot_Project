import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/vitals/domain/entity/bp_graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/repositories/vital_repository.dart';
import 'package:dartz/dartz.dart';

class GetBpGraphUsecase extends UseCase<List<BpGraphEntity>, GetBpGraphParam> {
  final VitalsRepository repository;

  GetBpGraphUsecase({required this.repository});

  @override
  Future<Either<Failure, List<BpGraphEntity>>> call(GetBpGraphParam params) =>
      repository.getBpGraphElement(
          month: params.month, year: params.year, patientId: params.patientId);
}

class GetBpGraphParam {
  final int month;
  final int year;
  final String patientId;
  GetBpGraphParam(
      {required this.patientId, required this.month, required this.year});
}
