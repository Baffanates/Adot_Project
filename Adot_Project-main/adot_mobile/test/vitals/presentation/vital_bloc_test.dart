import 'package:adot_mobile/core/error/failure.dart';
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
import 'package:adot_mobile/features/vitals/presentation/bloc/BloodPressureBloc/blood_pressure_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_bp_list/get_all_bp_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_sugar_level_list/get_all_sugar_level_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_weight_list/get_all_weight_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/sugar_level_bloc/sugar_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/vital_bloc/vitals_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'vital_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<AddBloodPressureUsecase>(),
  MockSpec<GetBloodPressureListUsecase>(),
  MockSpec<EditBloodPressureUsecase>(),
  MockSpec<DeleteBloodPressureUsecase>(),
  MockSpec<GetBpGraphUsecase>(),
  MockSpec<AddSugarLevelUsecase>(),
  MockSpec<EditSugarLevelUsecase>(),
  MockSpec<GetSugarLevelUsecase>(),
  MockSpec<DeleteSugarLevelUsecase>(),
  MockSpec<GetSugarGraphElementUsecase>(),
  MockSpec<AddWeightusecase>(),
  MockSpec<EditWeightUsecase>(),
  MockSpec<DeleteWeightUsecase>(),
  MockSpec<GetWeightListusecase>(),
  MockSpec<GetWeightGraphElement>(),
])
void main() {
  late MockAddBloodPressureUsecase addBloodPressureUsecase;
  late MockGetBloodPressureListUsecase getBloodPressureListUsecase;
  late MockEditBloodPressureUsecase editBloodPressureUsecase;
  late MockDeleteBloodPressureUsecase deleteBloodPressureUsecase;
  late MockGetBpGraphUsecase getBpGraphUsecase;

  late MockAddSugarLevelUsecase addSugarLevelUsecase;
  late MockEditSugarLevelUsecase editSugarLevelUsecase;
  late MockGetSugarLevelUsecase getSugarLevelUsecase;
  late MockDeleteSugarLevelUsecase deleteSugarLevelUsecase;
  late MockGetSugarGraphElementUsecase getSugarGraphElementUsecase;

  late MockAddWeightusecase addWeightusecase;
  late MockEditWeightUsecase editWeightUsecase;
  late MockDeleteWeightUsecase deleteWeightUsecase;
  late MockGetWeightListusecase getWeightListusecase;
  late MockGetWeightGraphElement getWeightGraphElement;

  late GetAllBpListBloc getAllBpListBloc;
  late GetAllSugarLevelListBloc getAllSugarLevelListBloc;
  late GetAllWeightListBloc getAllWeightListBloc;

  late BloodPressureBlocBloc bloodPressureBlocBloc;
  late VitalsBloc weightBloc;
  late SugarBlocBloc sugarBlocBloc;
  WeightEntity weightEntity =
      WeightEntity(createdAt: DateTime.now(), value: 20, unit: 'unit');
  SugarLevelEntity sugarEntity =
      SugarLevelEntity(createdAt: DateTime.now(), value: 20, unit: 'unit');
  BloodPressureEntity bpEntity = BloodPressureEntity(
      createdAt: DateTime.now(), diastolic: 20, systolic: 20, unit: ' unit');
  ServerFailure failure = ServerFailure();
  //
  setUp(() {
    addBloodPressureUsecase = MockAddBloodPressureUsecase();
    getBloodPressureListUsecase = MockGetBloodPressureListUsecase();
    editBloodPressureUsecase = MockEditBloodPressureUsecase();
    deleteBloodPressureUsecase = MockDeleteBloodPressureUsecase();
    getBpGraphUsecase = MockGetBpGraphUsecase();

    addSugarLevelUsecase = MockAddSugarLevelUsecase();
    editSugarLevelUsecase = MockEditSugarLevelUsecase();
    getSugarLevelUsecase = MockGetSugarLevelUsecase();
    deleteSugarLevelUsecase = MockDeleteSugarLevelUsecase();
    getSugarGraphElementUsecase = MockGetSugarGraphElementUsecase();

    addWeightusecase = MockAddWeightusecase();
    editWeightUsecase = MockEditWeightUsecase();
    deleteWeightUsecase = MockDeleteWeightUsecase();
    getWeightListusecase = MockGetWeightListusecase();
    getWeightGraphElement = MockGetWeightGraphElement();

    getAllBpListBloc = GetAllBpListBloc(getBloodPressureListUsecase);
    getAllSugarLevelListBloc = GetAllSugarLevelListBloc(getSugarLevelUsecase);
    getAllWeightListBloc = GetAllWeightListBloc(getWeightListusecase);

    bloodPressureBlocBloc = BloodPressureBlocBloc(
        addBloodPressureUsecase: addBloodPressureUsecase,
        editBloodPressureUsecase: editBloodPressureUsecase,
        deleteBloodPressureUsecase: deleteBloodPressureUsecase);

    weightBloc = VitalsBloc(
        addWeightUsecase: addWeightusecase,
        editWeightUsecase: editWeightUsecase,
        deleteWeightUsecase: deleteWeightUsecase);

    sugarBlocBloc = SugarBlocBloc(
        addSugarLevelUsecase: addSugarLevelUsecase,
        editSugarLevelUsecase: editSugarLevelUsecase,
        deleteSugarLevelUsecase: deleteSugarLevelUsecase);
  });

  group('BloodPressureBlocBloc', () {
    test('initial state should be ', () {
      expect(bloodPressureBlocBloc.state, BloodPressureBlocInitial());
    });
    blocTest(
      'AddBloodPressureEvent should emit new state',
      build: () {
        when(addBloodPressureUsecase.call(any))
            .thenAnswer((_) async => Right(bpEntity));
        return bloodPressureBlocBloc;
      },
      act: (bloc) => bloc.add(AddBloodPressureEvent(
          createdAt: DateTime.now(),
          diastolic: 20,
          systolic: 20,
          unit: 'unit')),
      expect: () => [
        AddBloodPressureLoadingState(),
        AddBloodPressureSuccessState(),
      ],
    );

    blocTest(
      'AddBloodPressureEvent should emit failed state',
      build: () {
        when(addBloodPressureUsecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return bloodPressureBlocBloc;
      },
      act: (bloc) => bloc.add(AddBloodPressureEvent(
          createdAt: DateTime.now(),
          diastolic: 20,
          systolic: 20,
          unit: 'unit')),
      expect: () => [
        AddBloodPressureLoadingState(),
        AddBloodPressureFailedState(),
      ],
    );

    blocTest(
      'EditBloodPressureEvent should emit success state',
      build: () {
        when(editBloodPressureUsecase.call(any))
            .thenAnswer((_) async => Right(bpEntity));
        return bloodPressureBlocBloc;
      },
      act: (bloc) => bloc.add(EditBloodPressureEvent(
          createdAt: DateTime.now(),
          diastolic: 20,
          systolic: 20,
          id: 'id',
          updatedAt: DateTime.now(),
          unit: 'unit')),
      expect: () => [
        EditBloodPressureLoadingState(),
        EditBloodPressureSuccessState(),
      ],
    );

    blocTest(
      'EditBloodPressureEvent should emit [Failed] state',
      build: () {
        when(editBloodPressureUsecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return bloodPressureBlocBloc;
      },
      act: (bloc) => bloc.add(EditBloodPressureEvent(
          createdAt: DateTime.now(),
          diastolic: 20,
          systolic: 20,
          id: 'id',
          updatedAt: DateTime.now(),
          unit: 'unit')),
      expect: () => [
        EditBloodPressureLoadingState(),
        EditBloodPressureFailedState(),
      ],
    );

    blocTest(
      'DeleteBloodPressureEvent should emit success state',
      build: () {
        when(deleteBloodPressureUsecase.call(any))
            .thenAnswer((_) async => Right(null));
        return bloodPressureBlocBloc;
      },
      act: (bloc) => bloc.add(DeleteBloodPressureEvent(
        bpId: 'id',
      )),
      expect: () => [
        DeleteBloodPressureLoadingState(),
        DeleteBloodPressureSuccessState(),
      ],
    );

    blocTest(
      'DeleteBloodPressureEvent should emit [Failed] state',
      build: () {
        when(deleteBloodPressureUsecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return bloodPressureBlocBloc;
      },
      act: (bloc) => bloc.add(DeleteBloodPressureEvent(
        bpId: 'id',
      )),
      expect: () => [
        DeleteBloodPressureLoadingState(),
        DeleteBloodPressureFailedState(),
      ],
    );
  });

  group('getAllBpListBloc', () {
    test('initial state should be ', () {
      expect(getAllBpListBloc.state, GetAllBpListInitial());
    });
    blocTest(
      'get blood pressure list event should emit success state',
      build: () {
        when(getBloodPressureListUsecase.call(any))
            .thenAnswer((_) async => Right([]));
        return getAllBpListBloc;
      },
      act: (bloc) => bloc.add(GetAllBpListEventImp()),
      expect: () => [
        GetAllBPListLoadingState(),
        GetAllBPListSuccessState(bpList: []),
      ],
    );

    blocTest(
      'get blood pressure list event should emit failed state',
      build: () {
        when(getBloodPressureListUsecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return getAllBpListBloc;
      },
      act: (bloc) => bloc.add(GetAllBpListEventImp()),
      expect: () => [
        GetAllBPListLoadingState(),
        GetAllBPListErrorState(),
      ],
    );

    //get list of blood pressure without loading
    blocTest(
      'get blood pressure list event should emit success state',
      build: () {
        when(getBloodPressureListUsecase.call(any))
            .thenAnswer((_) async => Right([]));
        return getAllBpListBloc;
      },
      act: (bloc) => bloc.add(GetAllBpListEventOther()),
      expect: () => [
        GetAllBPListSuccessState(bpList: []),
      ],
    );

    blocTest(
      'get blood pressure list event should emit failed state',
      build: () {
        when(getBloodPressureListUsecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return getAllBpListBloc;
      },
      act: (bloc) => bloc.add(GetAllBpListEventOther()),
      expect: () => [
        GetAllBPListErrorState(),
      ],
    );
  });

  //weight bloc test
  //weight bloc test
  //weight bloc test
  group('WeightBloc', () {
    test('initial state should be ', () {
      expect(weightBloc.state, VitalsInitial());
    });
    blocTest('add bloc should emit success state',
        build: () {
          when(addWeightusecase.call(any))
              .thenAnswer((realInvocation) async => Right(weightEntity));
          return weightBloc;
        },
        act: (bloc) => bloc.add(
            AddWeightEvent(unit: 'unit', value: 10, createdAt: DateTime.now())),
        expect: () => [
              AddWeightLoadingState(),
              AddWeightSuccessState(),
            ]);

    blocTest('add bloc should emit failed state',
        build: () {
          when(addWeightusecase.call(any))
              .thenAnswer((realInvocation) async => Left(failure));
          return weightBloc;
        },
        act: (bloc) => bloc.add(
            AddWeightEvent(unit: 'unit', value: 10, createdAt: DateTime.now())),
        expect: () => [
              AddWeightLoadingState(),
              AddWeightFailedState(),
            ]);

    blocTest('edit weight bloc should emit success state',
        build: () {
          when(editWeightUsecase.call(any))
              .thenAnswer((realInvocation) async => Right(weightEntity));
          return weightBloc;
        },
        act: (bloc) => bloc.add(EditWeightEvent(
            unit: 'unit',
            value: 10,
            createdAt: DateTime.now(),
            id: 'id',
            updatedAt: DateTime.now())),
        expect: () => [
              EditWeightLoadingState(),
              EditWeightSuccessState(),
            ]);

    blocTest('edit weight bloc should emit failed state',
        build: () {
          when(editWeightUsecase.call(any))
              .thenAnswer((realInvocation) async => Left(failure));
          return weightBloc;
        },
        act: (bloc) => bloc.add(EditWeightEvent(
            unit: 'unit',
            value: 10,
            createdAt: DateTime.now(),
            id: 'id',
            updatedAt: DateTime.now())),
        expect: () => [
              EditWeightLoadingState(),
              EditWeightFailedState(),
            ]);

    blocTest('delete weight bloc should emit success state',
        build: () {
          when(deleteWeightUsecase.call(any))
              .thenAnswer((realInvocation) async => Right(null));
          return weightBloc;
        },
        act: (bloc) => bloc.add(DeleteWeightEvent(id: 'id')),
        expect: () => [
              DeleteWeightLoadingState(),
              DeleteWeightSuccessState(),
            ]);

    blocTest('delete weight bloc should emit failed state',
        build: () {
          when(deleteWeightUsecase.call(any))
              .thenAnswer((realInvocation) async => Left(failure));
          return weightBloc;
        },
        act: (bloc) => bloc.add(DeleteWeightEvent(id: 'id')),
        expect: () => [
              DeleteWeightLoadingState(),
              DeleteWeightFailedState(),
            ]);
  });
  // get all weight list
  group('getAllWeightListBloc', () {
    test('initial state should be ', () {
      expect(getAllWeightListBloc.state, GetAllWeightListInitial());
    });
    blocTest(
      'get weight list event should emit success state',
      build: () {
        when(getWeightListusecase.call(any)).thenAnswer((_) async => Right([]));
        return getAllWeightListBloc;
      },
      act: (bloc) => bloc.add(GetAllWeightListEventImp()),
      expect: () => [
        GetAllWeightListLoadingState(),
        GetAllWeightListSuccessState(weightEntity: []),
      ],
    );
    blocTest(
      'get weight list event should emit failed state',
      build: () {
        when(getWeightListusecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return getAllWeightListBloc;
      },
      act: (bloc) => bloc.add(GetAllWeightListEventImp()),
      expect: () => [
        GetAllWeightListLoadingState(),
        GetAllWeightListErrorState(),
      ],
    );

    //get list of weight without loading

    blocTest(
      'get weight list event should emit success state',
      build: () {
        when(getWeightListusecase.call(any)).thenAnswer((_) async => Right([]));
        return getAllWeightListBloc;
      },
      act: (bloc) => bloc.add(GetAllWeightListEventOther()),
      expect: () => [
        GetAllWeightListSuccessState(weightEntity: []),
      ],
    );
    blocTest(
      'get weight list event should emit failed state',
      build: () {
        when(getWeightListusecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return getAllWeightListBloc;
      },
      act: (bloc) => bloc.add(GetAllWeightListEventOther()),
      expect: () => [
        GetAllWeightListErrorState(),
      ],
    );
  });

//sugar level bloc
//sugar level bloc
//sugar level bloc
  group('sugar bloc', () {
    test('initial state should be ', () {
      expect(sugarBlocBloc.state, SugarBlocInitial());
    });

    blocTest('add bloc should emit success state',
        build: () {
          when(addSugarLevelUsecase.call(any))
              .thenAnswer((realInvocation) async => Right(sugarEntity));
          return sugarBlocBloc;
        },
        act: (bloc) => bloc.add(AddSugarLevelEvent(
            unit: 'unit', value: 10, createdAt: DateTime.now())),
        expect: () => [
              AddSugarLevelLoadingState(),
              AddSugarLevelSuccessState(),
            ]);

    blocTest('add bloc should emit failed state',
        build: () {
          when(addSugarLevelUsecase.call(any))
              .thenAnswer((realInvocation) async => Left(failure));
          return sugarBlocBloc;
        },
        act: (bloc) => bloc.add(AddSugarLevelEvent(
            unit: 'unit', value: 10, createdAt: DateTime.now())),
        expect: () => [
              AddSugarLevelLoadingState(),
              AddSugarLevelFailedState(),
            ]);

    blocTest('edit bloc should emit success state',
        build: () {
          when(editSugarLevelUsecase.call(any))
              .thenAnswer((realInvocation) async => Right(sugarEntity));
          return sugarBlocBloc;
        },
        act: (bloc) => bloc.add(EditSugarLevelEvent(
            id: 'id',
            updatedAt: DateTime.now(),
            unit: 'unit',
            value: 10,
            createdAt: DateTime.now())),
        expect: () => [
              EditSugarLevelLoadingState(),
              EditSugarLevelSuccessState(),
            ]);

    blocTest('edit bloc should emit failed state',
        build: () {
          when(editSugarLevelUsecase.call(any))
              .thenAnswer((realInvocation) async => Left(failure));
          return sugarBlocBloc;
        },
        act: (bloc) => bloc.add(EditSugarLevelEvent(
            id: 'id',
            updatedAt: DateTime.now(),
            unit: 'unit',
            value: 10,
            createdAt: DateTime.now())),
        expect: () => [
              EditSugarLevelLoadingState(),
              EditSugarLevelFailedState(),
            ]);

    blocTest('delete bloc should emit success state',
        build: () {
          when(deleteSugarLevelUsecase.call(any))
              .thenAnswer((realInvocation) async => Right(sugarEntity));
          return sugarBlocBloc;
        },
        act: (bloc) => bloc.add(DeleteSugarLevelEvent(
              id: 'id',
            )),
        expect: () => [
              DeleteSugarLevelLoadingState(),
              DeleteSugarLevelSuccessState(),
            ]);

    blocTest('delete bloc should emit failed state',
        build: () {
          when(deleteSugarLevelUsecase.call(any))
              .thenAnswer((realInvocation) async => Left(failure));
          return sugarBlocBloc;
        },
        act: (bloc) => bloc.add(DeleteSugarLevelEvent(
              id: 'id',
            )),
        expect: () => [
              DeleteSugarLevelLoadingState(),
              DeleteSugarLevelFailedState(),
            ]);
  });

  //get all sugar
  group('getAllSugarList', () {
    test('initial state should be ', () {
      expect(getAllSugarLevelListBloc.state, GetAllSugarLevelListInitial());
    });
    blocTest(
      'get sugar list event should emit success state',
      build: () {
        when(getSugarLevelUsecase.call(any)).thenAnswer((_) async => Right([]));
        return getAllSugarLevelListBloc;
      },
      act: (bloc) => bloc.add(GetAllSugarLevelListEventImp()),
      expect: () => [
        GetAllSugarLevelListLoadingState(),
        GetAllSugarLevelListSuccessState(slList: []),
      ],
    );

    blocTest(
      'get sugar list event should emit failed state',
      build: () {
        when(getSugarLevelUsecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return getAllSugarLevelListBloc;
      },
      act: (bloc) => bloc.add(GetAllSugarLevelListEventImp()),
      expect: () => [
        GetAllSugarLevelListLoadingState(),
        GetAllSugarLevelListErrorState(),
      ],
    );

    //with out loading
    blocTest(
      'get sugar list event should emit success state',
      build: () {
        when(getSugarLevelUsecase.call(any)).thenAnswer((_) async => Right([]));
        return getAllSugarLevelListBloc;
      },
      act: (bloc) => bloc.add(GetAllSugarLevelListEventOther()),
      expect: () => [
        GetAllSugarLevelListSuccessState(slList: []),
      ],
    );

    blocTest(
      'get sugar list event should emit failed state',
      build: () {
        when(getSugarLevelUsecase.call(any))
            .thenAnswer((_) async => Left(failure));
        return getAllSugarLevelListBloc;
      },
      act: (bloc) => bloc.add(GetAllSugarLevelListEventOther()),
      expect: () => [
        GetAllSugarLevelListErrorState(),
      ],
    );
  });
}
