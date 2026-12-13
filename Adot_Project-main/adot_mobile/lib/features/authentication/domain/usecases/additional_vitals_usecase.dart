import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/authentication/domain/entities/additional_vitals_entity.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class AdditionalVitalsUseCase
    extends UseCase<AdditionalVitalsEntity, AdditionalVitalsParams> {
  final AuthenticationRepository authenticationRepository;

  AdditionalVitalsUseCase({
    required this.authenticationRepository,
  });
  @override
  Future<Either<Failure, AdditionalVitalsEntity>> call(
    AdditionalVitalsParams params,
  ) async {
    return authenticationRepository.sendAdditionalVitals(
        additionalVitalsParams: params);
  }
}

class AdditionalVitalsParams {
  DateTime? lastMentrualCycle;
  String? bloodType;
  DateTime? dueDate;
  int? selectedWeek;
  bool? isDiabetic;
  bool? isHypotensive;
  bool? isHypertensive;
  DateTime? birthDate;
  int? numberOfChildren;
  DateTime? firstUltraSoundDate;

  AdditionalVitalsParams({
    required this.lastMentrualCycle,
    required this.bloodType,
    required this.dueDate,
    required this.selectedWeek,
    required this.isDiabetic,
    required this.isHypotensive,
    required this.isHypertensive,
    required this.birthDate,
    required this.numberOfChildren,
    this.firstUltraSoundDate,
  });
}
