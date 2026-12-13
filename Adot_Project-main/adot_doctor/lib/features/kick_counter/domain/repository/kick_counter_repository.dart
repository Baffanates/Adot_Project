import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_doctor/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class KickCounterRepository {
  Future<Either<Failure, List<KickEntity>>> getKickList(
      GetKickListParam params);
}
