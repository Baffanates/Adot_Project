import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/vitals/data/data_sources/remote_datasource/Vital_remote_datasource.dart';
import 'package:adot_mobile/features/vitals/data/data_sources/remote_datasource/vital_local_datasource.dart';
import 'package:adot_mobile/features/vitals/data/repositories/vital_repository_implementation.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'vitals_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<VitalRemoteDatasourceImpl>(),
  MockSpec<VitalLocalDataSourceImpl>(),
  MockSpec<NetworkInfo>()
])
void main() {
  late MockVitalRemoteDatasourceImpl remoteDataSource;
  late MockVitalLocalDataSourceImpl localDataSource;
  late MockNetworkInfo networkInfo;
  late VitalRepositoryImplementation _repository;
  WeightEntity weightEntity =
      WeightEntity(unit: 'kg', createdAt: DateTime.now(), value: 20, id: 'id');
  SugarLevelEntity sugarEntity = SugarLevelEntity(
      unit: 'mg/dL', createdAt: DateTime.now(), value: 20, id: 'id');
  BloodPressureEntity bloodEntity = BloodPressureEntity(
      unit: 'mmHg',
      createdAt: DateTime.now(),
      systolic: 20,
      diastolic: 20,
      id: 'id');
  setUp(() {
    remoteDataSource = MockVitalRemoteDatasourceImpl();
    localDataSource = MockVitalLocalDataSourceImpl();
    networkInfo = MockNetworkInfo();
    _repository = VitalRepositoryImplementation(
      remoteDataSource,
      networkInfo,
      localDataSource,
    );
  });
  group('add weight test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.addWeight(any))
          .thenAnswer((realInvocation) async => weightEntity);
      final result = await _repository.addWeight(weightEntity: weightEntity);
      expect(result.isRight(), true);
    });
    test('should return success local', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => false);
      when(localDataSource.addWeight(any))
          .thenAnswer((realInvocation) async => weightEntity);
      final result = await _repository.addWeight(weightEntity: weightEntity);
      expect(result.isRight(), true);
    });
    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.addWeight(any))
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.addWeight(weightEntity: weightEntity);
      expect(result.isLeft(), true);
    });
  });
//edit weight
  group('edit weight test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.editWeight(any))
          .thenAnswer((realInvocation) async => weightEntity);
      final result = await _repository.editWeight(weightEntity: weightEntity);
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.editWeight(any))
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.editWeight(weightEntity: weightEntity);
      expect(result.isLeft(), true);
    });
  });
  //delete
  group('delete weight test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.deleteWeight(any))
          .thenAnswer((realInvocation) async => null);
      final result = await _repository.deleteWeight('id');
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.deleteWeight(any))
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.deleteWeight('id');
      expect(result.isLeft(), true);
    });
  });

  group('add sugar test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.addSugarLevel(any))
          .thenAnswer((realInvocation) async => sugarEntity);
      final result =
          await _repository.addSugarLevel(sugarLevelEntity: sugarEntity);
      expect(result.isRight(), true);
    });
    test('should return success local', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => false);
      when(localDataSource.addSugarLevel(any))
          .thenAnswer((realInvocation) async => sugarEntity);
      final result =
          await _repository.addSugarLevel(sugarLevelEntity: sugarEntity);
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.addSugarLevel(any))
          .thenAnswer((_) async => throw Exception);
      final result =
          await _repository.addSugarLevel(sugarLevelEntity: sugarEntity);
      expect(result.isLeft(), true);
    });
  });
  //edit sugar
  group('edit sugar test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.editSugarLevel(any))
          .thenAnswer((realInvocation) async => sugarEntity);
      final result =
          await _repository.editSugarLevel(sugarLevelEntity: sugarEntity);
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.editSugarLevel(any))
          .thenAnswer((_) async => throw Exception);
      final result =
          await _repository.editSugarLevel(sugarLevelEntity: sugarEntity);
      expect(result.isLeft(), true);
    });
  });
  //delete sugar
  group('delete sugar test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.deleteSugarLevel(any))
          .thenAnswer((realInvocation) async => null);
      final result = await _repository.deleteSugarlever('id');
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.deleteSugarLevel(any))
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.deleteSugarlever('id');
      expect(result.isLeft(), true);
    });
  });

  group('add blood pressure test test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.addBloodPressureLevel(any))
          .thenAnswer((realInvocation) async => bloodEntity);
      final result = await _repository.addBloodPressureLevel(
          bloodPressureEntity: bloodEntity);
      expect(result.isRight(), true);
    });

    test('should return success local', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => false);
      when(localDataSource.addBloodPressureLevel(any))
          .thenAnswer((realInvocation) async => bloodEntity);
      final result = await _repository.addBloodPressureLevel(
          bloodPressureEntity: bloodEntity);
      expect(result.isRight(), true);
    });
    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.addBloodPressureLevel(any))
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.addBloodPressureLevel(
          bloodPressureEntity: bloodEntity);
      expect(result.isLeft(), true);
    });
  });

  //edit blood pressure
  group('edit blood pressure test test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.editBloodPressureLevel(any))
          .thenAnswer((realInvocation) async => bloodEntity);
      final result = await _repository.editBloodPressureLevel(
          bloodPressureEntity: bloodEntity);
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.editBloodPressureLevel(any))
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.editBloodPressureLevel(
          bloodPressureEntity: bloodEntity);
      expect(result.isLeft(), true);
    });
  });
  //delete
  group('delete blood pressure test test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.deleteBloodPressureLevel(any))
          .thenAnswer((realInvocation) async => bloodEntity);
      final result = await _repository.deleteBloodPressurelever('id');
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.deleteBloodPressureLevel(any))
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.deleteBloodPressurelever('id');
      expect(result.isLeft(), true);
    });
  });
  //get weight
  group('get weight test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getWeightList())
          .thenAnswer((realInvocation) async => []);
      final result = await _repository.getWeightList();
      expect(result.isRight(), true);
    });
    test('should return success local', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => false);
      when(localDataSource.getWeightList())
          .thenAnswer((realInvocation) async => []);
      final result = await _repository.getWeightList();
      expect(result.isRight(), true);
    });
    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getWeightList())
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.getWeightList();
      expect(result.isLeft(), true);
    });
  });

  //get sugar
  group('get sugar test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getSugarLevelList())
          .thenAnswer((realInvocation) async => []);
      final result = await _repository.getSugarLevelList();
      expect(result.isRight(), true);
    });
    test('should return success local', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => false);
      when(localDataSource.getSugarLevelList())
          .thenAnswer((realInvocation) async => []);
      final result = await _repository.getSugarLevelList();
      expect(result.isRight(), true);
    });
    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getSugarLevelList())
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.getSugarLevelList();
      expect(result.isLeft(), true);
    });
  });

  //blood pressure
  group('get blood pressure test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getBloodPressureList())
          .thenAnswer((realInvocation) async => []);
      final result = await _repository.getBloodPressureList();
      expect(result.isRight(), true);
    });
    test('should return success local', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => false);
      when(localDataSource.getBloodPressureList())
          .thenAnswer((realInvocation) async => []);
      final result = await _repository.getBloodPressureList();
      expect(result.isRight(), true);
    });
    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getBloodPressureList())
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.getBloodPressureList();
      expect(result.isLeft(), true);
    });
  });
  //get graph weight data
  group('get graph weight test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getWeightGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => []);
      final result =
          await _repository.getWeightGraphElement(month: 12, year: 2023);
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getWeightGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((_) async => throw Exception);
      final result =
          await _repository.getWeightGraphElement(month: 12, year: 2023);
      expect(result.isLeft(), true);
    });
  });

  //get graph sugar data
  group('get graph sugar test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getSugarGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => []);
      final result =
          await _repository.getSugarGraphElement(month: 12, year: 2023);
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getSugarGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((_) async => throw Exception);
      final result =
          await _repository.getSugarGraphElement(month: 12, year: 2023);
      expect(result.isLeft(), true);
    });
  });
  //get graph blood pressure data
  group('get blood pressure graph test', () {
    test('should return success', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getBpGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => []);
      final result = await _repository.getBpGraphElement(month: 12, year: 2023);
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteDataSource.getBpGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((_) async => throw Exception);
      final result = await _repository.getBpGraphElement(month: 12, year: 2023);
      expect(result.isLeft(), true);
    });
  });
}
