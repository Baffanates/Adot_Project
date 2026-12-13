
import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/entities/doctor_entity.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class GetDoctorProfileUsecase extends UseCase<DoctorEntity, NoParams> {
  final AuthenticationRepository repository;

  GetDoctorProfileUsecase({required this.repository});

  @override
  Future<Either<Failure, DoctorEntity>> call(NoParams params) async {
    return await repository.getUserProfile();
  }
}