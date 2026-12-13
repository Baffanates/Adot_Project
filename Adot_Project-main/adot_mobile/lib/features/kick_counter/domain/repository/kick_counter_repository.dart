import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:dartz/dartz.dart';

abstract class KickCounterRepository {
  Future<Either<Failure, List<KickEntity>>> getKickList();
  Future<Either<Failure, void>> deleteKick({required String id});
  Future<Either<Failure, KickEntity>> addKick({required KickEntity entity});
  Future<Either<Failure, KickEntity>> updateKick({required KickEntity entity});
}
