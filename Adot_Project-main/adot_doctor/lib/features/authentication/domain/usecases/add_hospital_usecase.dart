import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/entities/hospital_entity.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class AddHospitalUsecase extends UseCase<void, AddHospitalParams> {
  final AuthenticationRepository repository;

  AddHospitalUsecase(this.repository);

  @override
  Future<Either<Failure, HospitalEntity>> call(AddHospitalParams params) async {
    return await repository.addHospital(query: params.hospitalName);
  }
}

class AddHospitalParams {
  final String hospitalName;

  AddHospitalParams({
    required this.hospitalName,
  });
}
