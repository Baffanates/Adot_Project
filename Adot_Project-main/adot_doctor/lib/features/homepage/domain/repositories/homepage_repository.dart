import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/homepage/data/models/homepage_model.dart';
import 'package:adot_doctor/features/homepage/domain/usecases/get_homepage_info_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class HomepageRepository {
  Future<Either<Failure, HomepageModel>> getHomePageInfo(HomePageParams params );
}
