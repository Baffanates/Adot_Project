import 'dart:convert';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/features/reminder/data/model/appointment_model.dart';
import 'package:adot_mobile/features/reminder/data/model/medication_model.dart';
import 'package:hive_flutter/adapters.dart';

abstract class ReminderLocalDataSource {
  Future<void> cacheAppointments(List<AppointmentModel> appointments);
  Future<void> cacheMedication(List<MedicationModel> medications);
  Future<List<MedicationModel>> getMedications();
  Future<List<AppointmentModel>> getAppointments();
}

class ReminderLocalDataSourceImpl implements ReminderLocalDataSource {
  @override
  Future<void> cacheAppointments(List<AppointmentModel> appointments) async {
    try {
      var box = await Hive.openBox(appointmentBox);
      box.deleteAll(box.keys.toList());
      for (AppointmentModel element in appointments) {
        print(element.id);
        box.put(element.id, jsonEncode(element.toJson()));
      }
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> cacheMedication(List<MedicationModel> medications) async {
    try {
      var box = await Hive.openBox(medicationBox);
      box.deleteAll(box.keys.toList());
      for (MedicationModel element in medications) {
        box.put(element.id, jsonEncode(element.toJson()));
      }
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<List<AppointmentModel>> getAppointments() async {
    try {
      var box = await Hive.openBox(appointmentBox);
      var appointments = box.values;

      return appointments
          .map<AppointmentModel>(
              (e) => AppointmentModel.fromJson(jsonDecode(e)))
          .toList();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<List<MedicationModel>> getMedications() async {
    try {
      var box = await Hive.openBox(medicationBox);
      var medications = box.values;
      return medications
          .map<MedicationModel>((e) => MedicationModel.fromJson(jsonDecode(e)))
          .toList();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }
}
