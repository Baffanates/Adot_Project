import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/tools/domain/entities/reference_entity.dart';
import 'package:adot_doctor/features/tools/domain/repositories/tools_repository.dart';
import 'package:dartz/dartz.dart';

class GetReferencesUseCase extends UseCase<List<ReferenceEntity>, NoParams>{
  final ToolsRepository referenceRepository;

  GetReferencesUseCase(this.referenceRepository);

  @override
  Future<Either<Failure, List<ReferenceEntity>>> call(NoParams params) async {
    return await referenceRepository.getReferences();
  }
}


class ReferenceParams {
  final String referenceId;

  ReferenceParams({required this.referenceId});
}