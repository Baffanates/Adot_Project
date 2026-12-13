import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/homepage/data/models/homepage_model.dart';
import 'package:adot_doctor/features/homepage/domain/repositories/homepage_repository.dart';
import 'package:dartz/dartz.dart';

class GetHomepageInfoUsecase extends UseCase<void, HomePageParams> {
  final HomepageRepository homepageRepository;

  GetHomepageInfoUsecase(this.homepageRepository);

  @override
  Future<Either<Failure, HomepageModel>> call(HomePageParams params) async {
    return await homepageRepository.getHomePageInfo(params);
  }
}

class HomePageParams {}
