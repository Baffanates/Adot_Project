import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/appointment/data/model/all_appointment_model.dart';
import 'package:adot_doctor/features/appointment/data/model/appointment_model.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_upcoming_appointment.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

abstract class AppointmentRemoteDataSource {
  Future<void> createAppointment(AppointmentParams params);
  Future<void> editAppointment(AppointmentParams params);
  Future<void> deleteAppointment(String id);
  Future<List<AppointmentModel>> getAppointments(GetAppointmentParams params);
  Future<AllAppointmentModel> getAppointmentsInNext30Days();
  Future<AllAppointmentModel> getAllAppointments(
      GetAppointmentParams params);
  Future<AppointmentModel> getUpcomingAppointment(GetUpcomingAppointmentParams params);
}

class AppointmentRemoteDataSourceImpl implements AppointmentRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();

  final http.Client client;

  AppointmentRemoteDataSourceImpl({required this.client});

  @override
  Future<void> createAppointment(AppointmentParams params) async {
    try {
      final response = await client.post(
          Uri.parse(
            createAppointmentUrl,
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode({
            "userId": params.patientId,
            "title": params.title,
            "description": params.description,
            "date": params.date.toIso8601String(),
            "endTime": params.endDate.toIso8601String(),
            "time": DateFormat("hh:mm a").format(params.time),
            "frequency": params.frequency,
            "reminder": params.reminder,
            "checklist": params.checklist
                .map((e) => {
                      "description": e.description,
                      "completed": e.completed,
                    })
                .toList()
          }));
      if (response.statusCode != 200) {
        throw Exception();
      }
    } catch (e) {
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
        throw Exception();
      }
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<void> editAppointment(AppointmentParams params) async {
    try {
      final response = await client.put(
          Uri.parse(
            "$editAppointmentUrl${params.id!}",
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode({
            "userId": params.patientId,
            "title": params.title,
            "description": params.description,
            "date": params.date.toIso8601String(),
            "endDate": params.endDate.toIso8601String(),
            "time": DateFormat("hh:mm a").format(params.time),
            "frequency": params.frequency,
            "reminder": params.reminder,
            "checklist": params.checklist
                .map((e) => {
                      "_id": e.id,
                      "description": e.description,
                      "completed": e.completed,
                    })
                .toList()
          }));
      if (response.statusCode != 200) {
        throw Exception();
      }
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<AppointmentModel>> getAppointments(
      GetAppointmentParams params) async {
    try {
      final response = await client.get(
        Uri.parse(
          "$getAppointmentsUrl${params.patientId}&filter=${params.filter ?? 'all'}&pageNumber=${params.pageNumber ?? '1'}&limit=${params.limit ?? '10'}",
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
        throw Exception();
      }
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<AllAppointmentModel> getAppointmentsInNext30Days() async {
    try {
      final response = await client.get(
        Uri.parse(
          getAppointmentsInNext30DaysUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return AllAppointmentModel.fromJson(responseJson);
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<AllAppointmentModel> getAllAppointments(
      GetAppointmentParams params) async {
    try {
      final response = await client.get(
        Uri.parse(
          getAllAppointmentsUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return  AllAppointmentModel.fromJson(responseJson);
      } else {
        throw Exception();
      }
    } catch (e) {
      throw Exception();
    }
  }
  
  @override
  Future<AppointmentModel> getUpcomingAppointment(GetUpcomingAppointmentParams params) async{
    try {
      final response = await client.get(
        Uri.parse(
          getUpcomingAppointmentsUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return AppointmentModel.fromJson(responseJson);
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }
}
