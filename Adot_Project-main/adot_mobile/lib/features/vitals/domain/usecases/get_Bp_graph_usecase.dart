import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/bp_graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class GetBpGraphUsecase extends UseCase<List<BpGraphEntity>, GetBpGraphParam> {
  final VitalsRepository repository;

  GetBpGraphUsecase({required this.repository});

  @override
  Future<Either<Failure, List<BpGraphEntity>>> call(GetBpGraphParam params) =>
      repository.getBpGraphElement(month: params.month, year: params.year);
}

class GetBpGraphParam {
  final int month;
  final int year;
  GetBpGraphParam({required this.month, required this.year});
}
