import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class AddPatientNoteUsecase extends UseCase<void, AddPatientNoteParam> {
  PatientInfoRepository patientInfoRepository;
  AddPatientNoteUsecase(this.patientInfoRepository);
  @override
  Future<Either<Failure, void>> call(AddPatientNoteParam params) async {
    return await patientInfoRepository.addPatientNote(params);
  }
}

class AddPatientNoteParam {
  String title;
  String note;
  String patientId;
  AddPatientNoteParam(
      {required this.title, required this.note, required this.patientId});
}
