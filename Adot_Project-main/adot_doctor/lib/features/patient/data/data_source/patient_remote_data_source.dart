import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/patient/data/model/Patient_model.dart';
import 'package:adot_doctor/features/patient/data/model/edit_patient_model.dart';
import 'package:adot_doctor/features/patient/data/model/patientNoteModel.dart';
import 'package:adot_doctor/features/patient/data/model/patients_list_model.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_note_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addNewPatientUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addPateientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/editPatientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/edit_patient_info_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:http/http.dart' as http;

abstract class PatientRemoteDatasource {
  Future<PatientEntity> getPatientInfo(String patientId);
  Future<EditPatientInfoParam> editPatientInfo(EditPatientInfoParam param);
  Future<PatientListModel> getPatients(GetPatientsParam params);
  Future<PatientListModel> getPatientsNext30Days(GetPatientsParam params);
  Future<PatientEntity> searchPatient(String phoneNumber);
  Future<void> addPatientToDoctor(String patientId);
  Future<void> addNewPatient(AddNewPatientParam param);
  Future<void> deletePatientNote(String noteId);
  Future<List<PatientNoteEntity>> getPatientNotes(String patientId);
  Future<void> addPatientNote(AddPatientNoteParam param);
  Future<void> editPatientNote(EditPatientNoteParam param);
}

class PatientRemoteDatasourceImpl implements PatientRemoteDatasource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();
  http.Client client;
  PatientRemoteDatasourceImpl({required this.client});

  @override
  Future<PatientEntity> getPatientInfo(String patientId) async {
    try {
      final response = await client.get(
        Uri.parse(getPatientInfoUrl + patientId),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);

      final PatientEntity patient = PatientModel.fromJson(result['data']);

      return patient;
    } on ServerException catch (e) {
      print(e.errorMessage);
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<EditPatientInfoParam> editPatientInfo(
      EditPatientInfoParam param) async {
    try {
      final response = await client.put(
        Uri.parse(editPatientInfoUrl + param.patientId!),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: jsonEncode({
          "HIV": param.hiv,
          "HBSAG": param.hbsag,
          "Pelvimetry": param.pelvimetry,
          "VDRL": param.vdrl,
          "abortion": param.abortion,
          "numberOfAbortion": param.numberOfAbortion,
          "CS": param.cs,
          "SVD": param.svd,
        }),
      );
      print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);

      final EditPatientInfoParam patient =
          EditPatientInfoModel.fromJson(result['data']['updatedInfo']);

      return patient;
    } on ServerException catch (e) {
      print(e.errorMessage);
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<PatientListModel> getPatients(GetPatientsParam params) async {
    try {
      final response = await client.get(
        Uri.parse(
            '$getPatientsUrl?keyword=${params.query}&sortBy=${params.sortBy ?? ""}&trimester=${params.trimester ?? ''}&status=${params.status ?? ''}&pageNumber=${params.pageNumber}&limit=${params.limit}&sortOrder=${params.order ?? ''}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = json.decode(response.body)['data'];

      return PatientListModel.fromJson(result);
    } on ServerException catch (e) {
      print(e.errorMessage);
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<PatientEntity> searchPatient(String phoneNumber) async {
    try {
      final response = await client.post(
        Uri.parse(searchPatientUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: jsonEncode({
          "phoneNumber": '+251${phoneNumber.substring(1)}',
        }),
      );

      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);

      final PatientEntity patient = PatientModel.fromJson(result['data']);

      return patient;
    } on ServerException catch (e) {
      print(e.errorMessage);
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> addPatientToDoctor(String patientId) async {
    try {
      final response = await client.post(
        Uri.parse(addPatientDoctorUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: jsonEncode({
          "patient": patientId,
        }),
      );

      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      print(e.errorMessage);
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> addNewPatient(AddNewPatientParam param) async {
    print(param.firstName);
    try {
      final response = await client.post(
        Uri.parse(addNewPatientUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: jsonEncode({
          "firstName": param.firstName,
          "lastName": param.lastName,
          "phoneNumber": param.phoneNumber,
          "email": param.email,
          "lastManstrialCycle": param.lmp?.toIso8601String(),
          "gestationalAge": param.gestationalAge,
          "firstUltrasoundDate": param.firstUltrasoundDate?.toIso8601String(),
        }),
      );
      print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      print(e.errorMessage);

      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> addPatientNote(AddPatientNoteParam param) async {
    print(param.title);
    print(param.note);
    print(param.patientId);
    try {
      final response = await client.post(
        Uri.parse(addPatientNoteUrl + param.patientId),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: jsonEncode({
          "title": param.title,
          "note": param.note,
        }),
      );
      print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<void> deletePatientNote(String noteId) async {
    try {
      final response = await client.delete(
        Uri.parse(deletePatientNoteUrl + noteId),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );

      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<void> editPatientNote(EditPatientNoteParam param) async {
    try {
      final response = await client.put(
        Uri.parse(editPatientNoteUrl + param.noteId),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: jsonEncode({
          "title": param.title,
          "note": param.note,
        }),
      );

      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<PatientNoteEntity>> getPatientNotes(String patientId) async {
    try {
      final response = await client.get(
        Uri.parse(getPatientNoteUrl + patientId),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );

      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);
      List<PatientNoteEntity> notes = [];
      for (var item in result['data']) {
        notes.add(PatientNoteModel.fromJson(item));
      }
      return notes;
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<PatientListModel> getPatientsNext30Days(
      GetPatientsParam params) async {
    try {
      final response = await client.get(
        Uri.parse(getPatientsNext30DaysUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = json.decode(response.body)['data'];
      return PatientListModel.fromJson(result);
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }
}
