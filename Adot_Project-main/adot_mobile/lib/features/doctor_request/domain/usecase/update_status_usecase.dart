import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/doctor_request/domain/entity/doctor_entity.dart';
import 'package:adot_mobile/features/doctor_request/domain/repository/doctor_request_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateStatusUsecase implements UseCase<void, UpdateStatusParams> {
  DoctorRequestRepository doctorRequestRepository;

  UpdateStatusUsecase(this.doctorRequestRepository);

  @override
  Future<Either<Failure, void>> call(UpdateStatusParams params) {
    return doctorRequestRepository.updateStatus(params);
  }
}

class UpdateStatusParams{
  String doctorid;

  UpdateStatusParams(this.doctorid);
}
