import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/reminder/data/model/appointment_model.dart';
import 'package:adot_mobile/features/reminder/data/model/medication_model.dart';
import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/meal_time.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/update_checklist_usecase.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:http/http.dart' as http;

abstract class ReminderRemoteDataSource {
  Future<void> createAppointment(AppointmentParams params);
  Future<void> editAppointment(AppointmentParams params);
  Future<void> deleteAppointment(String id);
  Future<void> createMedication(MedicationParams params);
  Future<void> editMedication(MedicationParams params);
  Future<void> deleteMedication(String id);
  Future<List<AppointmentModel>> getAppointments();
  Future<List<MedicationModel>> getMedications();
  Future<void> updateChecklist(CheckListParams params);
}

class ReminderRemoteDataSourceImpl implements ReminderRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();

  final http.Client client;

  ReminderRemoteDataSourceImpl({required this.client});

  @override
  Future<void> createAppointment(AppointmentParams params) async {
    try {
      final response = await client.post(
          Uri.parse(
            addAppointmentUrl,
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode({
            "title": params.title,
            "description": params.description,
            "date": params.date.toIso8601String(),
            "time": DateFormat("hh:mm a").format(params.time),
            "frequency":
                AppointmentFrequency.getEnglishMapping(params.frequency),
            "reminder": AppointmentReminder.getEnglishMapping(params.reminder),
            "checklist": params.checklist
                .map((e) => {
                      "description": e.description,
                      "completed": e.completed,
                    })
                .toList()
          }));
      if (response.statusCode != 200) {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<void> deleteAppointment(String id) async {
    try {
      final response = await client.delete(
        Uri.parse(
          "$deleteAppointmentUrl$id",
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode != 200) {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<void> editAppointment(AppointmentParams params) async {
    try {
      final response = await client.put(
          Uri.parse(
            "$editAppointmentUrl${params.id}",
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode({
            "title": params.title,
            "description": params.description,
            "date": params.date.toIso8601String(),
            "time": DateFormat("hh:mm a").format(params.time),
            "frequency":
                AppointmentFrequency.getEnglishMapping(params.frequency),
            "reminder": AppointmentFrequency.getEnglishMapping(params.reminder),
            "checklist": params.checklist
                .map((e) => {
                      "_id": e.id,
                      "description": e.description,
                      "completed": e.completed,
                    })
                .toList()
          }));
      if (response.statusCode != 200) {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<void> createMedication(MedicationParams params) async {
    print(params.time.toIso8601String());
    try {
      final response = await client.post(
          Uri.parse(
            addMedicationUrl,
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
            "mealTime": MealTime.getEnglishMapping(params.mealTime),
            "reminder": MedicationReminder.getEnglishMapping(params.reminder),
            "frequency": MedicationFrequency.getEnglishMapping(params.frequency)
          }));
      if (response.statusCode != 200) {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<void> deleteMedication(String id) async {
    try {
      final response = await client.delete(
        Uri.parse(
          "$deleteMedicationUrl$id",
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode != 200) {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<void> editMedication(MedicationParams params) async {
    try {
      final response = await client.put(
          Uri.parse(
            "$editMedicationUrl${params.id}",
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
            "mealTime": MealTime.getEnglishMapping(params.mealTime),
            "reminder": MedicationReminder.getEnglishMapping(params.reminder),
            "frequency": MedicationFrequency.getEnglishMapping(params.frequency)
          }));
      if (response.statusCode != 200) {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<List<AppointmentModel>> getAppointments() async {
    try {
      final response = await client.get(
        Uri.parse(
          getAppointmentsUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson
            .map<AppointmentModel>((e) => AppointmentModel.fromJson(e))
            .toList();
      } else {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<List<MedicationModel>> getMedications() async {
    try {
      final response = await client.get(
        Uri.parse(
          getMedicationsUrl,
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
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<void> updateChecklist(CheckListParams params) async {
    try {
      final response = await client.patch(
          Uri.parse(
            "$updateChecklistUrl${params.appointmentId}/checklist/${params.checklistItemId}",
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode({
            "completed": params.completed,
          }));
      if (response.statusCode != 200) {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }
}
