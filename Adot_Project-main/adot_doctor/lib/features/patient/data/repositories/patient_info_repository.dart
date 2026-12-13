import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/patient/data/data_source/patient_remote_data_source.dart';
import 'package:adot_doctor/features/patient/data/model/patients_list_model.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_note_entity.dart';
import 'package:adot_doctor/features/patient/domain/entities/patients_list_entity.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addNewPatientUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addPateientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/editPatientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/edit_patient_info_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:dartz/dartz.dart';

class PatientInfoRepositoryImpl implements PatientInfoRepository {
  PatientRemoteDatasource patientRemoteDatasource;
  NetworkInfo networkInfo;

  PatientInfoRepositoryImpl(this.patientRemoteDatasource, this.networkInfo);

  @override
  Future<Either<Failure, PatientEntity>> getPatientInfo(
      String patientId) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.getPatientInfo(patientId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, EditPatientInfoParam>> editPatientInfo(
      EditPatientInfoParam params) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.editPatientInfo(params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, PatientListModel>> getPatients(
      GetPatientsParam params) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.getPatients(params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, PatientEntity>> searchPatientInfo(
      String phoneNumber) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.searchPatient(phoneNumber);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addPatientDoctor(String patientId) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result =
          await patientRemoteDatasource.addPatientToDoctor(patientId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addNewPatient(AddNewPatientParam params) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.addNewPatient(params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addPatientNote(
      AddPatientNoteParam params) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.addPatientNote(params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deletePatientNote(String id) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.deletePatientNote(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> editPatientNote(
      EditPatientNoteParam params) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.editPatientNote(params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<PatientNoteEntity>>> getPatientNotes(
      String patientId) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.getPatientNotes(patientId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, PatientsListEntity>> getPatientsNext30Days(GetPatientsParam params) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await patientRemoteDatasource.getPatientsNext30Days(params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
