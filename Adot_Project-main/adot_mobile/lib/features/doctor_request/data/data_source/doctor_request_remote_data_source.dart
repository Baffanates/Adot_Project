import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/doctor_request/data/model/doctor_model.dart';
import 'package:adot_mobile/features/doctor_request/domain/usecase/update_status_usecase.dart';
import 'package:adot_mobile/features/quiz/data/model/question_model.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_category_model.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_model.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:http/http.dart' as http;

abstract class DoctorRequestRemoteDataSource {
  Future<List<DoctorModel>> getMyDoctors();
  Future<DoctorModel> getDoctor();
  Future<void> updateStatus(UpdateStatusParams params);
}

class DoctorRequestRemoteDataSourceImpl
    implements DoctorRequestRemoteDataSource {
  final http.Client client;

  String? get token => UserSimplePrefernce.getToken();

  DoctorRequestRemoteDataSourceImpl({required this.client});

  @override
  Future<DoctorModel> getDoctor() async {
    try {
      final response = await client.get(
        Uri.parse(
          "",
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];

        return DoctorModel.fromJson(responseJson);
      } else {
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<List<DoctorModel>> getMyDoctors() async {
    try {
      final response = await client.get(
        Uri.parse(
          getDoctors,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data']['doctors'];
        List<DoctorModel> doctors = responseJson
            .map<DoctorModel>((e) => DoctorModel.fromJson(e))
            .toList();

        return doctors;
      } else {
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<void> updateStatus(UpdateStatusParams params) async {
    try {
      final response = await client.post(
        Uri.parse(
          updateDoctorStatus + params.doctorid,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode != 200) {
        throw ServerException();
      } else {
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }
}
