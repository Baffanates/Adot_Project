import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_note_entity.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class GetPatientNotesUsecase
    extends UseCase<List<PatientNoteEntity>, GetPatientNotesParam> {
  PatientInfoRepository patientInfoRepository;
  GetPatientNotesUsecase(this.patientInfoRepository);
  @override
  Future<Either<Failure, List<PatientNoteEntity>>> call(
      GetPatientNotesParam params) async {
    return await patientInfoRepository.getPatientNotes(params.patientId);
  }
}

class GetPatientNotesParam {
  String patientId;
  GetPatientNotesParam({required this.patientId});
}
