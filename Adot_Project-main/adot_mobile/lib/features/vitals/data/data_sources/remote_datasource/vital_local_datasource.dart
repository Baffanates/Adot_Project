import 'dart:convert';

import 'package:adot_mobile/features/vitals/data/models/blood_pressure_model.dart';
import 'package:adot_mobile/features/vitals/data/models/sugar_level_model.dart';
import 'package:adot_mobile/features/vitals/data/models/weight_model.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/bp_graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:hive/hive.dart';

abstract class VitalLocalDataSource {
  Future<List<WeightEntity>?> getWeightList();
  Future<WeightEntity> editWeight(WeightEntity weightEntity);
  Future<WeightEntity> addWeight(WeightEntity weightEntity);
  Future<void> deleteWeight(String id);
  Future<List<GraphEntity>> getWeightGraphElement(
      {required int month, required int year});
  Future<void> deleteAllWeight();
  Future<void> deleteAllBloodPressure();
  Future<void> deleteAllSugarLevel();

  //blood pressure

  Future<List<BloodPressureEntity>?> getBloodPressureList();
  Future<BloodPressureEntity> editBloodPressureLevel(
      BloodPressureEntity bloodPressureEntity);
  Future<BloodPressureEntity> addBloodPressureLevel(
      BloodPressureEntity bloodPressureEntity);
  Future<void> deleteBloodPressureLevel(String id);
  Future<List<BpGraphEntity>> getBpGraphElement(
      {required int month, required int year});
  //sugar level
  Future<List<SugarLevelEntity>?> getSugarLevelList();
  Future<SugarLevelEntity> editSugarLevel(SugarLevelEntity sugarLevelEntity);
  Future<SugarLevelEntity> addSugarLevel(SugarLevelEntity sugarLevelEntity);
  Future<void> deleteSugarLevel(String id);
  Future<List<GraphEntity>> getSugarGraphElement(
      {required int month, required int year});
}

class VitalLocalDataSourceImpl implements VitalLocalDataSource {
  @override
  Future<BloodPressureEntity> addBloodPressureLevel(
      BloodPressureEntity bloodPressureEntity) async {
    try {
      var box = await Hive.openBox("bloodPressure");
      await box.put(
          bloodPressureEntity.id,
          jsonEncode({
            "_id": bloodPressureEntity.id,
            "userId": bloodPressureEntity.userId,
            "unit": bloodPressureEntity.unit,
            "systolic": bloodPressureEntity.systolic,
            "diastolic": bloodPressureEntity.diastolic,
            "sysmin": bloodPressureEntity.sysmin,
            "sysmax": bloodPressureEntity.sysmax,
            "diamin": bloodPressureEntity.diamin,
            "diamax": bloodPressureEntity.diamax,
            "flag": bloodPressureEntity.flag,
            "min": bloodPressureEntity.min,
            "max": bloodPressureEntity.max,
            "createdAt": bloodPressureEntity.createdAt.toIso8601String(),
            "updatedAt": bloodPressureEntity.updatedAt?.toIso8601String(),
          }));
    } catch (e) {}
    return bloodPressureEntity;
  }

  @override
  Future<SugarLevelEntity> addSugarLevel(
      SugarLevelEntity sugarLevelEntity) async {
    try {
      var box = await Hive.openBox("sugar");
      await box.put(
          sugarLevelEntity.id,
          jsonEncode({
            "userId": sugarLevelEntity.userId,
            "unit": sugarLevelEntity.unit,
            "value": sugarLevelEntity.value,
            "flag": sugarLevelEntity.flag,
            "min": sugarLevelEntity.min,
            "max": sugarLevelEntity.max,
            "createdAt": sugarLevelEntity.createdAt.toIso8601String(),
            "updatedAt": sugarLevelEntity.updatedAt?.toIso8601String(),
            "_id": sugarLevelEntity.id,
          }));
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
    return sugarLevelEntity;
  }

  @override
  Future<WeightEntity> addWeight(WeightEntity weightEntity) async {
    try {
      var box = await Hive.openBox("weight");
      await box.put(
          weightEntity.id,
          jsonEncode({
            "_id": weightEntity.id,
            "userId": weightEntity.userId,
            "unit": weightEntity.unit,
            "value": weightEntity.value,
            "flag": weightEntity.flag,
            "min": weightEntity.min,
            "max": weightEntity.max,
            "trimester": weightEntity.trimester,
            "createdAt": weightEntity.createdAt.toIso8601String(),
            "updatedAt": weightEntity.updatedAt!.toIso8601String(),
          }));
    } catch (e) {}
    return weightEntity;
  }

  @override
  Future<void> deleteBloodPressureLevel(String id) {
    // TODO: implement deleteBloodPressureLevel
    throw UnimplementedError();
  }

  @override
  Future<void> deleteSugarLevel(String id) {
    // TODO: implement deleteSugarLevel
    throw UnimplementedError();
  }

  @override
  Future<void> deleteWeight(String id) {
    // TODO: implement deleteWeight
    throw UnimplementedError();
  }

  @override
  Future<BloodPressureEntity> editBloodPressureLevel(
      BloodPressureEntity bloodPressureEntity) {
    // TODO: implement editBloodPressureLevel
    throw UnimplementedError();
  }

  @override
  Future<SugarLevelEntity> editSugarLevel(SugarLevelEntity sugarLevelEntity) {
    // TODO: implement editSugarLevel
    throw UnimplementedError();
  }

  @override
  Future<WeightEntity> editWeight(WeightEntity weightEntity) {
    // TODO: implement editWeight
    throw UnimplementedError();
  }

  @override
  Future<List<BloodPressureEntity>?> getBloodPressureList() async {
    try {
      var box = await Hive.openBox("bloodPressure");
      var bloodPressures = box.values;
      if (bloodPressures.isEmpty) {
        return [];
      }
      return bloodPressures
          .map((bloodPressure) =>
              BloodPressureModel.fromJson(jsonDecode(bloodPressure)))
          .toList();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<List<BpGraphEntity>> getBpGraphElement(
      {required int month, required int year}) {
    // TODO: implement getBpGraphElement
    throw UnimplementedError();
  }

  @override
  Future<List<GraphEntity>> getSugarGraphElement(
      {required int month, required int year}) {
    // TODO: implement getSugarGraphElement
    throw UnimplementedError();
  }

  @override
  Future<List<SugarLevelEntity>?> getSugarLevelList() async {
    try {
      var box = await Hive.openBox('sugar');
      var sugars = box.values;
      print(sugars);

      if (sugars.isEmpty) {
        return [];
      }
      return sugars
          .map((sugar) => SugarLevelModel.fromJson(jsonDecode(sugar)))
          .toList();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<List<GraphEntity>> getWeightGraphElement(
      {required int month, required int year}) {
    // TODO: implement getWeightGraphElement
    throw UnimplementedError();
  }

  @override
  Future<List<WeightEntity>?> getWeightList() async {
    try {
      var box = await Hive.openBox("weight");
      var weights = box.values;
      if (weights.isEmpty) {
        return [];
      }
      return weights
          .map((weight) => WeightModel.fromJson(jsonDecode(weight)))
          .toList();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> deleteAllBloodPressure() async {
    var box = await Hive.openBox("bloodPressure");
    await box.clear();
  }

  @override
  Future<void> deleteAllSugarLevel() async {
    var box = await Hive.openBox("sugar");
    await box.clear();
  }

  @override
  Future<void> deleteAllWeight() async {
    var box = await Hive.openBox("weight");
    await box.clear();
  }
}
