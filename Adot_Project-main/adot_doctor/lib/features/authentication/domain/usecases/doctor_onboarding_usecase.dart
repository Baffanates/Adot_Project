import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class DoctorOnboardingUsecase extends UseCase<void, DoctorOnboardingParams> {
  final AuthenticationRepository repository;

  DoctorOnboardingUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(DoctorOnboardingParams params) async {
    print('object');
    return await repository.doctorOnboarding(params: params);
  }
}

class DoctorOnboardingParams {
  final String yearsOfExp;
  final String currentAffiliation;
  final String fieldOfSpeciality;
  final String token;

  DoctorOnboardingParams({
    required this.yearsOfExp,
    required this.currentAffiliation,
    required this.fieldOfSpeciality,
    required this.token
  });
}
