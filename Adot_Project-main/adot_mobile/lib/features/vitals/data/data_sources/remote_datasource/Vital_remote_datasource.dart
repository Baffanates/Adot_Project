import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/vitals/data/models/blood_pressure_model.dart';
import 'package:adot_mobile/features/vitals/data/models/bp_graph_model.dart';
import 'package:adot_mobile/features/vitals/data/models/graph_model.dart';
import 'package:adot_mobile/features/vitals/data/models/sugar_level_model.dart';
import 'package:adot_mobile/features/vitals/data/models/weight_model.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/bp_graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:http/http.dart' as http;

abstract class VitalRemoteDatasource {
  //weight
  Future<List<WeightEntity>> getWeightList();
  Future<WeightEntity> editWeight(WeightEntity weightEntity);
  Future<WeightEntity> addWeight(WeightEntity weightEntity);
  Future<void> deleteWeight(String id);
  Future<List<GraphEntity>> getWeightGraphElement(
      {required int month, required int year});

  //blood pressure

  Future<List<BloodPressureEntity>> getBloodPressureList();
  Future<BloodPressureEntity> editBloodPressureLevel(
      BloodPressureEntity bloodPressureEntity);
  Future<BloodPressureEntity> addBloodPressureLevel(
      BloodPressureEntity bloodPressureEntity);
  Future<void> deleteBloodPressureLevel(String id);
  Future<List<BpGraphEntity>> getBpGraphElement(
      {required int month, required int year});
  //sugar level
  Future<List<SugarLevelEntity>> getSugarLevelList();
  Future<SugarLevelEntity> editSugarLevel(SugarLevelEntity sugarLevelEntity);
  Future<SugarLevelEntity> addSugarLevel(SugarLevelEntity sugarLevelEntity);
  Future<void> deleteSugarLevel(String id);
  Future<List<GraphEntity>> getSugarGraphElement(
      {required int month, required int year});
}

class VitalRemoteDatasourceImpl implements VitalRemoteDatasource {
  http.Client client;
  VitalRemoteDatasourceImpl({required this.client});
  String? get token => UserSimplePrefernce.getToken();

  String? get userId => UserSimplePrefernce.getUserId();
  @override
  Future<WeightEntity> addWeight(WeightEntity weightEntity) async {
    print(weightEntity.value);
    try {
      final response = await client.post(Uri.parse(addWeightUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({
            'unit': weightEntity.unit,
            'weight': weightEntity.value,
            'userId': userId,
            'createdAt': weightEntity.createdAt.toIso8601String()
          }));
      print(response.body);
      if (response.statusCode != 200) {
        throw Exception();
      }
      final result = jsonDecode(response.body);
      return WeightModel.fromJson(result['data']);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> deleteWeight(String id) async {
    try {
      final response = await client.delete(
        Uri.parse('$deleteWeightUrl$id'),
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
  Future<WeightEntity> editWeight(WeightEntity weightEntity) async {
    try {
      final response = await client.put(
          Uri.parse('$editWeightUrl${weightEntity.id}'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({
            'unit': weightEntity.unit,
            'weight': weightEntity.value,
            'createdAt': weightEntity.createdAt.toIso8601String()
          }));
      final result = jsonDecode(response.body);

      return WeightModel.fromJson(result['data']);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<WeightEntity>> getWeightList() async {
    try {
      final response = await client.get(
        Uri.parse(getWeightlistUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      final result = jsonDecode(response.body);
      List<WeightEntity> weightList = [];
      for (int i = 0; i < result['data'].length; i++) {
        weightList.add(WeightModel.fromJson(result['data'][i]));
      }
      return weightList;
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<BloodPressureEntity> addBloodPressureLevel(
      BloodPressureEntity bloodPressureEntity) async {
    try {
      final response = await client.post(Uri.parse(addBloodPressureUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({
            'unit': bloodPressureEntity.unit,
            'systolicPressure': bloodPressureEntity.systolic,
            'diastolicPressure': bloodPressureEntity.diastolic,
            'userId': userId,
            'createdAt': bloodPressureEntity.createdAt.toIso8601String()
          }));
      // print(response.body);

      final result = jsonDecode(response.body);
      // print('Im hear');
      print(result['data']);
      return BloodPressureModel.fromJson(result['data']);
    } catch (e) {
      // print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<SugarLevelEntity> addSugarLevel(
      SugarLevelEntity sugarLevelEntity) async {
    try {
      final response = await client.post(
        Uri.parse(addSugarLevelUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: json.encode({
          'unit': sugarLevelEntity.unit,
          'bloodSugarLevel': sugarLevelEntity.value,
          'userId': userId,
          'createdAt': sugarLevelEntity.createdAt.toIso8601String()
        }),
      );
      print(response.body);

      final result = jsonDecode(response.body);
      return SugarLevelModel.fromJson(result['data']);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<void> deleteBloodPressureLevel(String id) async {
    try {
      final result = await client.delete(
        Uri.parse('$deleteBloodPressureUrl$id'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (result.statusCode != 200) {
        throw Exception();
      }
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<void> deleteSugarLevel(String id) async {
    try {
      final result = await client.delete(
        Uri.parse('$deleteSugarLevelUrl$id'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (result.statusCode != 200) {
        throw Exception();
      }
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<BloodPressureEntity> editBloodPressureLevel(
      BloodPressureEntity bloodPressureEntity) async {
    try {
      final response = await client.put(
          Uri.parse('$editBloodPressureUrl${bloodPressureEntity.id}'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({
            'unit': bloodPressureEntity.unit,
            'systolicPressure': bloodPressureEntity.systolic.ceil(),
            'diastolicPressure': bloodPressureEntity.diastolic.ceil(),
            'createdAt': bloodPressureEntity.createdAt.toIso8601String()
          }));
      final result = jsonDecode(response.body);
      print(response.body);
      return BloodPressureModel.fromJson(result['data']);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<SugarLevelEntity> editSugarLevel(
      SugarLevelEntity sugarLevelEntity) async {
    try {
      final response = await client.put(
          Uri.parse('$editSugarLevelUrl${sugarLevelEntity.id}'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({
            'unit': sugarLevelEntity.unit,
            'bloodSugarLevel': sugarLevelEntity.value,
            'createdAt': sugarLevelEntity.createdAt.toIso8601String()
          }));
      final result = jsonDecode(response.body);

      return SugarLevelModel.fromJson(result['data']);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<BloodPressureEntity>> getBloodPressureList() async {
    try {
      final response = await client.get(
        Uri.parse(getBloodPressureListUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      final result = jsonDecode(response.body);
      List<BloodPressureEntity> bloodList = [];
      for (int i = 0; i < result['data'].length; i++) {
        bloodList.add(BloodPressureModel.fromJson(result['data'][i]));
      }

      return bloodList;
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<SugarLevelEntity>> getSugarLevelList() async {
    try {
      final response = await client.get(
        Uri.parse(getSugarLevelListUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      final result = jsonDecode(response.body);
      List<SugarLevelEntity> sugarList = [];
      for (int i = 0; i < result['data'].length; i++) {
        sugarList.add(SugarLevelModel.fromJson(result['data'][i]));
      }
      return sugarList;
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<GraphEntity>> getWeightGraphElement(
      {required int month, required int year}) async {
    try {
      final response = await client.post(Uri.parse(getWeightGraphUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({'month': month, 'year': year}));
      // print(response.body);

      final result = jsonDecode(response.body);
      List<GraphEntity> graphList = [];
      for (int i = 0; i < result['data'].length; i++) {
        graphList.add(GraphModel.fromJson(result['data'][i]));
      }
      return graphList;
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<GraphEntity>> getSugarGraphElement(
      {required int month, required int year}) async {
    try {
      final response = await client.post(Uri.parse(getsugarGraphUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({'month': month, 'year': year}));
      // print(response.body);

      final result = jsonDecode(response.body);
      List<GraphEntity> graphList = [];
      for (int i = 0; i < result['data'].length; i++) {
        graphList.add(GraphModel.fromJson(result['data'][i]));
      }
      return graphList;
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<BpGraphEntity>> getBpGraphElement(
      {required int month, required int year}) async {
    try {
      final response = await client.post(Uri.parse(getBpUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({'month': month, 'year': year}));
      // print(response.body);

      final result = jsonDecode(response.body);
      List<BpGraphEntity> graphList = [];
      for (int i = 0; i < result['data'].length; i++) {
        graphList.add(BpGraphModel.fromJson(result['data'][i]));
      }
      return graphList;
    } catch (e) {
      throw Exception();
    }
  }
}
