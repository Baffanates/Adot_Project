import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class EditPatientNoteUsecase extends UseCase<void, EditPatientNoteParam> {
  PatientInfoRepository patientInfoRepository;
  EditPatientNoteUsecase(this.patientInfoRepository);

  @override
  Future<Either<Failure, void>> call(EditPatientNoteParam params) async {
    return await patientInfoRepository.editPatientNote(params);
  }
}

class EditPatientNoteParam {
  String title;
  String note;
  String noteId;
  EditPatientNoteParam(
      {required this.title, required this.note, required this.noteId});
}
