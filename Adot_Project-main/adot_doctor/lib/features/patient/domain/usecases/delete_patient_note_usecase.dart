import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class DeletePatientNoteUsecase extends UseCase<void, DeletePatientNoteParam> {
  PatientInfoRepository patientInfoRepository;
  DeletePatientNoteUsecase(this.patientInfoRepository);

  @override
  Future<Either<Failure, void>> call(DeletePatientNoteParam params) async {
    return await patientInfoRepository.deletePatientNote(params.noteId);
  }
}

class DeletePatientNoteParam {
  String noteId;
  DeletePatientNoteParam({required this.noteId});
}
