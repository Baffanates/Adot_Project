import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/vitals/data/repositories/vital_repository_implementation.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/add_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/add_sugar_level_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/add_weight_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_sugar_level.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_weight_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_sugar_level_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_weight_useCase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_Bp_graph_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_sugar_graph_element.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_sugar_level_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_weight.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_weight_graph_element.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'vitals_usecase_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<VitalRepositoryImplementation>(),
])
void main() {
  late MockVitalRepositoryImplementation vitalRepository;
  late AddBloodPressureUsecase addBloodPressureUsecase;
  late GetBloodPressureListUsecase getBloodPressureUsecase;
  late EditBloodPressureUsecase editBloodPressureUsecase;
  late DeleteBloodPressureUsecase deleteBloodPressureUsecase;
  late GetBpGraphUsecase getBpGraphUsecase;

  late AddSugarLevelUsecase addSugarLevelUsecase;
  late EditSugarLevelUsecase editSugarLevelUsecase;
  late GetSugarLevelUsecase getSugarLevelUsecase;
  late DeleteSugarLevelUsecase deleteSugarLevelUsecase;
  late GetSugarGraphElementUsecase getSugarGraphElementUsecase;

  late AddWeightusecase addWeightusecase;
  late EditWeightUsecase editWeightUsecase;
  late DeleteWeightUsecase deleteWeightUsecase;
  late GetWeightListusecase getWeightUsecase;
  late GetWeightGraphElement getWeightGraphElement;
  final failure = ServerFailure();
  WeightEntity weightEntity =
      WeightEntity(unit: 'kg', createdAt: DateTime.now(), id: 'id', value: 20);
  SugarLevelEntity sugarLevelEntity = SugarLevelEntity(
      createdAt: DateTime.now(), id: 'id', value: 20, unit: 'unit');
  BloodPressureEntity bloodPressureEntity = BloodPressureEntity(
      createdAt: DateTime.now(),
      id: 'id',
      diastolic: 20,
      systolic: 20,
      unit: 'unit');
  // Add blood pressure usecase
  setUp(() {
    vitalRepository = MockVitalRepositoryImplementation();
    addBloodPressureUsecase = AddBloodPressureUsecase(
      vitalRepository,
    );
    getBloodPressureUsecase = GetBloodPressureListUsecase(
      vitalRepository,
    );
    editBloodPressureUsecase = EditBloodPressureUsecase(
      vitalRepository,
    );
    deleteBloodPressureUsecase = DeleteBloodPressureUsecase(
      vitalRepository,
    );
    getBpGraphUsecase = GetBpGraphUsecase(
      repository: vitalRepository,
    );
    addSugarLevelUsecase = AddSugarLevelUsecase(
      vitalRepository,
    );
    editSugarLevelUsecase = EditSugarLevelUsecase(
      vitalRepository,
    );
    addWeightusecase = AddWeightusecase(vitalRepository);
    getSugarLevelUsecase = GetSugarLevelUsecase(
      vitalRepository,
    );
    deleteSugarLevelUsecase = DeleteSugarLevelUsecase(
      vitalRepository,
    );
    getSugarGraphElementUsecase = GetSugarGraphElementUsecase(
      vitalRepository,
    );
    addWeightusecase = AddWeightusecase(
      vitalRepository,
    );
    editWeightUsecase = EditWeightUsecase(
      vitalRepository,
    );
    deleteWeightUsecase = DeleteWeightUsecase(
      vitalRepository,
    );
    getWeightUsecase = GetWeightListusecase(
      vitalRepository,
    );
    getWeightGraphElement = GetWeightGraphElement(
      repository: vitalRepository,
    );
  });
  group('add blood pressure usecase', () {
    test('should add blood pressure', () async {
      when(vitalRepository.addBloodPressureLevel(
              bloodPressureEntity: anyNamed('bloodPressureEntity')))
          .thenAnswer((realInvocation) async => Right(bloodPressureEntity));
      final result = await addBloodPressureUsecase(AddBloodPressureParam(
        createdAt: bloodPressureEntity.createdAt,
        diastolic: bloodPressureEntity.diastolic,
        systolic: bloodPressureEntity.systolic,
        unit: bloodPressureEntity.unit,
      ));
      expect(result.isRight(), true);
    });
    test('should return excetion while adding blood pressure', () async {
      when(vitalRepository.addBloodPressureLevel(
              bloodPressureEntity: anyNamed('bloodPressureEntity')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await addBloodPressureUsecase(AddBloodPressureParam(
        createdAt: bloodPressureEntity.createdAt,
        diastolic: bloodPressureEntity.diastolic,
        systolic: bloodPressureEntity.systolic,
        unit: bloodPressureEntity.unit,
      ));
      expect(result.isLeft(), true);
    });
  });

  //edit blood pressure

  group('edit blood pressure usecase', () {
    test('should edit blood pressure', () async {
      when(vitalRepository.editBloodPressureLevel(
              bloodPressureEntity: anyNamed('bloodPressureEntity')))
          .thenAnswer((realInvocation) async => Right(bloodPressureEntity));
      final result = await editBloodPressureUsecase(EditBloodPresureParam(
        id: 'id',
        createdAt: bloodPressureEntity.createdAt,
        diastolic: bloodPressureEntity.diastolic,
        systolic: bloodPressureEntity.systolic,
        updatedAt: DateTime.now(),
        unit: bloodPressureEntity.unit,
      ));
      expect(result.isRight(), true);
    });
    test('should  throw exception while editing  blood pressure', () async {
      when(vitalRepository.editBloodPressureLevel(
              bloodPressureEntity: anyNamed('bloodPressureEntity')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await editBloodPressureUsecase(EditBloodPresureParam(
        id: 'id',
        createdAt: bloodPressureEntity.createdAt,
        diastolic: bloodPressureEntity.diastolic,
        systolic: bloodPressureEntity.systolic,
        updatedAt: DateTime.now(),
        unit: bloodPressureEntity.unit,
      ));
      expect(result.isLeft(), true);
    });
  });

  //delete blood pressure
  group('delete blood pressure usecase', () {
    test('should delete blood pressure', () async {
      when(vitalRepository.deleteBloodPressurelever(any))
          .thenAnswer((realInvocation) async => Right(null));
      final result =
          await deleteBloodPressureUsecase(DeleteBloodPressureParam('id'));
      expect(result.isRight(), true);
    });
    test('should delete blood pressure exception', () async {
      when(vitalRepository.deleteBloodPressurelever(any))
          .thenAnswer((realInvocation) async => Left(failure));
      final result =
          await deleteBloodPressureUsecase(DeleteBloodPressureParam('id'));
      expect(result.isLeft(), true);
    });
  });
  //get blood pressure
  group('get blood pressure usecase', () {
    test('should get blood pressure', () async {
      when(vitalRepository.getBloodPressureList())
          .thenAnswer((realInvocation) async => Right([]));
      final result = await getBloodPressureUsecase(GetBloodPressureParam());
      expect(result.isRight(), true);
    });
    test('should get blood pressure exception', () async {
      when(vitalRepository.getBloodPressureList())
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await getBloodPressureUsecase(GetBloodPressureParam());
      expect(result.isLeft(), true);
    });
  });
//get blood pressure graph element

  group('get blood pressure usecase', () {
    test('should get blood pressure graph', () async {
      when(vitalRepository.getBpGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => Right([]));
      final result =
          await getBpGraphUsecase(GetBpGraphParam(month: 12, year: 2003));
      expect(result.isRight(), true);
    });
    test('should get blood pressure graph exception', () async {
      when(vitalRepository.getBpGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => Left(failure));

      final result =
          await getBpGraphUsecase(GetBpGraphParam(month: 12, year: 2003));
      expect(result.isLeft(), true);
    });
  });

  // add sugar level
  group('add sugar level usecase', () {
    test('should add sugar level', () async {
      when(vitalRepository.addSugarLevel(
              sugarLevelEntity: anyNamed('sugarLevelEntity')))
          .thenAnswer((realInvocation) async => Right(sugarLevelEntity));
      final result = await addSugarLevelUsecase(AddSugarLevelParam(
        createdAt: sugarLevelEntity.createdAt,
        unit: sugarLevelEntity.unit,
        value: sugarLevelEntity.value,
      ));
      expect(result.isRight(), true);
    });
    test('should throw exception while adding sugar level ', () async {
      when(vitalRepository.addSugarLevel(
              sugarLevelEntity: anyNamed('sugarLevelEntity')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await addSugarLevelUsecase(AddSugarLevelParam(
        createdAt: sugarLevelEntity.createdAt,
        unit: sugarLevelEntity.unit,
        value: sugarLevelEntity.value,
      ));
      expect(result.isLeft(), true);
    });
  });
  //edit sugar level usecase
  group('edit sugar level usecase', () {
    test('should edit sugar level', () async {
      when(vitalRepository.editSugarLevel(
              sugarLevelEntity: anyNamed('sugarLevelEntity')))
          .thenAnswer((realInvocation) async => Right(sugarLevelEntity));
      final result = await editSugarLevelUsecase(EditSugarLevelParam(
        id: 'id',
        createdAt: sugarLevelEntity.createdAt,
        unit: sugarLevelEntity.unit,
        value: sugarLevelEntity.value,
        updatedAt: DateTime.now(),
      ));
      expect(result.isRight(), true);
    });
    test('should throw exception while editing sugar level ', () async {
      when(vitalRepository.editSugarLevel(
              sugarLevelEntity: anyNamed('sugarLevelEntity')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await editSugarLevelUsecase(EditSugarLevelParam(
        id: 'id',
        createdAt: sugarLevelEntity.createdAt,
        unit: sugarLevelEntity.unit,
        value: sugarLevelEntity.value,
        updatedAt: DateTime.now(),
      ));
      expect(result.isLeft(), true);
    });
  });
  // delete sugar level usecase
  group('delete sugar level usecase', () {
    test('should delete sugar level', () async {
      when(vitalRepository.deleteSugarlever(any))
          .thenAnswer((realInvocation) async => Right(null));
      final result = await deleteSugarLevelUsecase(DeleteSugarLevelParam('id'));
      expect(result.isRight(), true);
    });
    test('should throw exception', () async {
      when(vitalRepository.deleteSugarlever(any))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await deleteSugarLevelUsecase(DeleteSugarLevelParam('id'));
      expect(result.isLeft(), true);
    });
  });

  //get sugar
  group('get sugar usecase', () {
    test('should return success', () async {
      when(vitalRepository.getSugarLevelList())
          .thenAnswer((realInvocation) async => Right([]));
      final result = await getSugarLevelUsecase(GetSugarLevelParam());
      expect(result.isRight(), true);
    });
    test('should return exception', () async {
      when(vitalRepository.getSugarLevelList())
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await getSugarLevelUsecase(GetSugarLevelParam());
      expect(result.isLeft(), true);
    });
  });

  group('get sugar graph element', () {
    test('should get sugar graph', () async {
      when(vitalRepository.getSugarGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => Right([]));
      final result = await getSugarGraphElementUsecase(
          GetSugarElementParam(month: 12, year: 2003));
      expect(result.isRight(), true);
    });
    test('should get exception while getting sugar graph', () async {
      when(vitalRepository.getSugarGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await getSugarGraphElementUsecase(
          GetSugarElementParam(month: 12, year: 2003));
      expect(result.isLeft(), true);
    });
  });

  //add weight
  group('add weight usecase', () {
    test('should add weight', () async {
      when(vitalRepository.addWeight(weightEntity: anyNamed('weightEntity')))
          .thenAnswer((realInvocation) async => Right(weightEntity));
      final result = await addWeightusecase(AddWeightParam(
        createdAt: weightEntity.createdAt,
        unit: weightEntity.unit,
        value: weightEntity.value!,
      ));
      expect(result.isRight(), true);
    });
    test('should throw exception while adding weight', () async {
      when(vitalRepository.addWeight(weightEntity: anyNamed('weightEntity')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await addWeightusecase(AddWeightParam(
        createdAt: weightEntity.createdAt,
        unit: weightEntity.unit,
        value: weightEntity.value!,
      ));
      expect(result.isLeft(), true);
    });
  });
  //edit weight usecase
  group('edit weight usecase', () {
    test('should edit weight', () async {
      when(vitalRepository.editWeight(weightEntity: anyNamed('weightEntity')))
          .thenAnswer((realInvocation) async => Right(weightEntity));
      final result = await editWeightUsecase(EditWeightParam(
        createdAt: weightEntity.createdAt,
        unit: weightEntity.unit,
        value: weightEntity.value!,
        id: 'id',
        updatedAt: DateTime.now(),
      ));
      expect(result.isRight(), true);
    });
    test('should throw exception', () async {
      when(vitalRepository.editWeight(weightEntity: anyNamed('weightEntity')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await editWeightUsecase(EditWeightParam(
        createdAt: weightEntity.createdAt,
        unit: weightEntity.unit,
        value: weightEntity.value!,
        id: 'id',
        updatedAt: DateTime.now(),
      ));
      expect(result.isLeft(), true);
    });
  });
  //delete weight usecase
  group('delete weight usecase', () {
    test('should delete weight', () async {
      when(vitalRepository.deleteWeight(any))
          .thenAnswer((realInvocation) async => Right(null));
      final result = await deleteWeightUsecase(DeleteWeightParam('id'));
      expect(result.isRight(), true);
    });
    test('should throw exception while deleting weight', () async {
      when(vitalRepository.deleteWeight(any))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await deleteWeightUsecase(DeleteWeightParam('id'));
      expect(result.isLeft(), true);
    });
  });
  //get weight usecase
  group('get weight usecase', () {
    test('should return success', () async {
      when(vitalRepository.getWeightList())
          .thenAnswer((realInvocation) async => Right([]));
      final result = await getWeightUsecase(WeightParam());
      expect(result.isRight(), true);
    });
    test('should return exception', () async {
      when(vitalRepository.getWeightList())
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await getWeightUsecase(WeightParam());
      expect(result.isLeft(), true);
    });
  });
  group('get weight element', () {
    test('should get weight graph', () async {
      when(vitalRepository.getWeightGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => Right([]));
      final result = await getWeightGraphElement(
          GetWeightGraphParam(month: 12, year: 2003));
      expect(result.isRight(), true);
    });
    test('should get exception while getting weight graph', () async {
      when(vitalRepository.getWeightGraphElement(
              month: anyNamed('month'), year: anyNamed('year')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await getWeightGraphElement(
          GetWeightGraphParam(month: 12, year: 2003));
      expect(result.isLeft(), true);
    });
  });
}
