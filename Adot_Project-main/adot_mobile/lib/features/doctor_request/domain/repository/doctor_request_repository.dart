import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/doctor_request/data/model/doctor_model.dart';
import 'package:adot_mobile/features/doctor_request/domain/usecase/update_status_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class DoctorRequestRepository {
  Future<Either<Failure, List<DoctorModel>>> getMyDoctors();
  Future<Either<Failure, DoctorModel>> getDoctor();
  Future<Either<Failure, void>> updateStatus(UpdateStatusParams params);
}
