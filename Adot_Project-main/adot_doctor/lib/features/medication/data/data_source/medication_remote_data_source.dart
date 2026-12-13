import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/medication/data/model/medication_model.dart';
import 'package:adot_doctor/features/medication/domain/usecase/add_medication_usecase.dart';
import 'package:adot_doctor/features/medication/domain/usecase/get_medication_usecase.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

abstract class MedicationRemoteDataSource {
  Future<List<MedicationModel>> getMedications(MedicationGetParams params);
  Future<void> createMedication(MedicationParams params);
  Future<void> editMedication(MedicationParams params);
}

class MedicationRemoteDataSourceImpl implements MedicationRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();

  final http.Client client;

  MedicationRemoteDataSourceImpl({required this.client});

  @override
  Future<List<MedicationModel>> getMedications(
      MedicationGetParams params) async {
    try {
      final response = await client.get(
        Uri.parse(
          "$getMedicationsUrl${params.patientId}?keyword=${params.query}&status=${params.statusFilter ?? ''}&sortBy=${params.frequencyFilter ?? ''}&taken=${params.mealFilter ?? ''}",
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson
            .map<MedicationModel>((e) => MedicationModel.fromJson(e))
            .toList();
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<void> createMedication(MedicationParams params) async {
    try {
      final response = await client.post(
          Uri.parse(
            createMedicationUrl + params.patientId,
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode({
            "name": params.name,
            "type": params.type,
            "dosage": params.dosage,
            "startDate": params.startDate.toIso8601String(),
            "time": DateFormat("hh:mm a").format(params.time),
            "mealTime": params.mealTime,
            "reminder": params.reminder,
            "frequency": params.frequency,
            "endDate": params.endDate.toIso8601String()
          }));
      if (response.statusCode != 200) {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<void> editMedication(MedicationParams params) async {
    try {
      final response = await client.put(
          Uri.parse(
            "$editMedicationUrl?userId=${params.patientId}&medId=${params.id!}",
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode({
            "name": params.name,
            "type": params.type,
            "dosage": params.dosage,
            "startDate": params.startDate.toIso8601String(),
            "time": DateFormat("hh:mm a").format(params.time),
            "mealTime": params.mealTime,
            "reminder": params.reminder,
            "frequency": params.frequency,
            "endDate": params.endDate.toIso8601String()
          }));
      if (response.statusCode != 200) {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }
}
