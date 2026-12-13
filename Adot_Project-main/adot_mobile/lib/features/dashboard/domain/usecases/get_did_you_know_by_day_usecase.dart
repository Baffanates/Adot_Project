import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:dartz/dartz.dart';

class GetDidYouKnowByDayUsecase
    extends UseCase<DidYouKnowEntity, DidYouKnowByDayParam> {
  DashboardRepository dashboardRepository;
  GetDidYouKnowByDayUsecase(this.dashboardRepository);
  @override
  Future<Either<Failure, DidYouKnowEntity>> call(DidYouKnowByDayParam params) =>
      dashboardRepository.getDidYouKnowInfoByDay(day: params.day);
}

class DidYouKnowByDayParam {
  int day;
  DidYouKnowByDayParam(this.day);
}
