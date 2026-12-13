import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/doctor_request/domain/entity/doctor_entity.dart';
import 'package:adot_mobile/features/doctor_request/domain/repository/doctor_request_repository.dart';
import 'package:dartz/dartz.dart';

class GetDoctorsUsecase implements UseCase<List<DoctorEntity>, NoParams> {
  DoctorRequestRepository doctorRequestRepository;

  GetDoctorsUsecase(this.doctorRequestRepository);

  @override
  Future<Either<Failure, List<DoctorEntity>>> call(NoParams params) {
    return doctorRequestRepository.getMyDoctors();
  }
}
