import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:dartz/dartz.dart';

class GetDidYouKnowUsecase extends UseCase<DidYouKnowEntity, DidYouKnowParam> {
  DashboardRepository dashboardRepository;
  GetDidYouKnowUsecase(this.dashboardRepository);
  @override
  Future<Either<Failure, DidYouKnowEntity>> call(DidYouKnowParam params) =>
      dashboardRepository.getDidYouKnowInfo();
}

class DidYouKnowParam {}
