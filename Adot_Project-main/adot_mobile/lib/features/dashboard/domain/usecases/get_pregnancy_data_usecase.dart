import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/pregnancy_data_entity.dart';
import 'package:adot_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:dartz/dartz.dart';

class GetPregnancyDataUseCase
    implements UseCase<PregnancyDataEntity, NoParams> {
  DashboardRepository dashboardRepository;
  GetPregnancyDataUseCase({
    required this.dashboardRepository,
  });
  @override
  Future<Either<Failure, PregnancyDataEntity>> call(NoParams params) async {
    return await dashboardRepository.getPregnancyData();
  }
}
