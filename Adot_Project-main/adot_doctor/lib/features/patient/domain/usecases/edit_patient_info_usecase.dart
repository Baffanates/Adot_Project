import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class EditPatientInfoUsecase
    extends UseCase<EditPatientInfoParam, EditPatientInfoParam> {
  PatientInfoRepository patientInfoRepository;
  EditPatientInfoUsecase(this.patientInfoRepository);

  @override
  Future<Either<Failure, EditPatientInfoParam>> call(
      EditPatientInfoParam params) async {
    return await patientInfoRepository.editPatientInfo(params);
  }
}

class EditPatientInfoParam {
  bool? hiv;
  bool? hbsag;
  bool? pelvimetry;
  bool? vdrl;
  bool? abortion;
  int? numberOfAbortion;
  int? cs;
  int? svd;
  String? patientId;

  EditPatientInfoParam({
    this.hiv,
    this.hbsag,
    this.pelvimetry,
    this.vdrl,
    this.abortion,
    this.numberOfAbortion,
    this.cs,
    this.svd,
    this.patientId,
  });
}
