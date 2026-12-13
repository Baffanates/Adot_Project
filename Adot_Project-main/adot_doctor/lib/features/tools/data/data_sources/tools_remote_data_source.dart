import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/tools/data/models/due_date_calculator_model.dart';
import 'package:adot_doctor/features/tools/data/models/reference_model.dart';
import 'package:adot_doctor/features/tools/domain/usecases/get_due_date_usecase.dart';
import 'package:http/http.dart' as http;

abstract class ToolsRemoteDataSource {
  Future<DueDateCalculatorModel> getDueDate(DueDateParams params);
  Future<List<ReferenceModel>> getRefrences();
}

class ToolsRemoteDataSourceImpl
    implements ToolsRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();

  final http.Client client;

  ToolsRemoteDataSourceImpl({required this.client});

  @override
  Future<DueDateCalculatorModel> getDueDate(DueDateParams params) async {
    try {
      final response = await client.post(
        Uri.parse(
          calculateDueDateUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          "method": params.method,
          "lastPeriodDate": params.date.toIso8601String(),
          "ultrasoundDate": params.date.toIso8601String(),
          "gestationalAge": params.gestationalAge,
        }),
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return DueDateCalculatorModel.fromJson(responseJson);
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<List<ReferenceModel>> getRefrences() async {
    try {
      final response = await client.get(
        Uri.parse(
          getReferencesUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson.map<ReferenceModel>((x) => ReferenceModel.fromJson(x)).toList();
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }
}
