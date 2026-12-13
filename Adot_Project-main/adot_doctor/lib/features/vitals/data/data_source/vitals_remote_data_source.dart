import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/vitals/data/model/blood_pressure_model.dart';
import 'package:adot_doctor/features/vitals/data/model/bp_graph_model.dart';
import 'package:adot_doctor/features/vitals/data/model/graph_model.dart';
import 'package:adot_doctor/features/vitals/data/model/sugar_level_model.dart';
import 'package:adot_doctor/features/vitals/data/model/weight_model.dart';
import 'package:adot_doctor/features/vitals/domain/entity/blood_pressure_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/bp_graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/sugar_level_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/weightEntity.dart';
import 'package:http/http.dart' as http;

abstract class VitalsRemoteDatasource {
  Future<List<WeightEntity>> getWeightList({required String patientId});
  Future<List<GraphEntity>> getWeightGraphElement(
      {required int month, required int year, required String patientId});
  Future<List<BloodPressureEntity>> getBloodPressureList(
      {required String patientId});
  Future<List<BpGraphEntity>> getBpGraphElement(
      {required int month, required int year, required String patientId});
  Future<List<SugarLevelEntity>> getSugarLevelList({required String patientId});

  Future<List<GraphEntity>> getSugarGraphElement(
      {required int month, required int year, required String patientId});
}

class VitalsRemoteDatasourceImpl implements VitalsRemoteDatasource {
  String? token = UserSimplePrefernce.getToken();

  final http.Client client;
  VitalsRemoteDatasourceImpl({required this.client});

  @override
  Future<List<BloodPressureEntity>> getBloodPressureList(
      {required String patientId}) async {
    try {
      final response = await client.get(
        Uri.parse(getBloodPressureListUrl + patientId),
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
      List<BloodPressureEntity> bloodList = [];
      for (int i = 0; i < result['data'].length; i++) {
        bloodList.add(BloodPressureModel.fromJson(result['data'][i]));
      }

      return bloodList;
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<BpGraphEntity>> getBpGraphElement(
      {required int month,
      required int year,
      required String patientId}) async {
    try {
      final response = await client.post(Uri.parse(getBpGraphUrl + patientId),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({'month': month, 'year': year}));
      // print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);
      List<BpGraphEntity> graphList = [];
      for (int i = 0; i < result['data'].length; i++) {
        graphList.add(BpGraphModel.fromJson(result['data'][i]));
      }
      return graphList;
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<GraphEntity>> getSugarGraphElement(
      {required int month,
      required int year,
      required String patientId}) async {
    try {
      final response = await client.post(
          Uri.parse(getsugarGraphUrl + patientId),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({'month': month, 'year': year}));
      // print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);
      List<GraphEntity> graphList = [];
      for (int i = 0; i < result['data'].length; i++) {
        graphList.add(GraphModel.fromJson(result['data'][i]));
      }
      return graphList;
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<SugarLevelEntity>> getSugarLevelList(
      {required String patientId}) async {
    try {
      final response = await client.get(
        Uri.parse(getSugarLevelListUrl + patientId),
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

      List<SugarLevelEntity> sugarList = [];
      for (int i = 0; i < result['data'].length; i++) {
        sugarList.add(SugarLevelModel.fromJson(result['data'][i]));
      }
      return sugarList;
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<GraphEntity>> getWeightGraphElement(
      {required int month,
      required int year,
      required String patientId}) async {
    print(getWeightGraphUrl + patientId);
    try {
      final response = await client.post(
          Uri.parse(getWeightGraphUrl + patientId),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({'month': month, 'year': year}));
      print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);
      List<GraphEntity> graphList = [];
      for (int i = 0; i < result['data'].length; i++) {
        graphList.add(GraphModel.fromJson(result['data'][i]));
      }
      return graphList;
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<WeightEntity>> getWeightList({required String patientId}) async {
    try {
      final response = await client.get(
        Uri.parse(getWeightlistUrl + patientId),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      print(response.body);
      final result = jsonDecode(response.body);
      print(result);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      List<WeightEntity> weightList = [];
      for (int i = 0; i < result['data'].length; i++) {
        weightList.add(WeightModel.fromJson(result['data'][i]));
      }
      return weightList;
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw Exception();
    }
  }
}
