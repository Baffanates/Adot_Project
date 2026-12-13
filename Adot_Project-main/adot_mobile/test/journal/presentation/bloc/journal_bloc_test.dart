import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/add_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/delete_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/edit_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/get_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/search_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/get_all_journal/get_all_journal_bloc.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/journal_bloc/journal_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'journal_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<AddJournalUsecase>(),
  MockSpec<GetJournalUsecase>(),
  MockSpec<EditJournalUsecase>(),
  MockSpec<DeleteJournalUsecase>(),
  MockSpec<SearchJournalUsecase>()
])
void main() {
  late GetAllJournalBloc getAllJournalBloc;
  late JournalBloc journalBloc;
  late MockAddJournalUsecase mockAddJournalUsecase;
  late MockGetJournalUsecase mockGetJournalUsecase;
  late MockEditJournalUsecase mockEditJournalUsecase;
  late MockDeleteJournalUsecase mockDeleteJournalUsecase;
  late MockSearchJournalUsecase mockSearchJournalUsecase;
  List<JournalEntity> journals = [];
  JournalEntity journal = JournalEntity(title: '', content: '');
  ServerFailure failure = ServerFailure();

  setUp(() {
    mockAddJournalUsecase = MockAddJournalUsecase();
    mockGetJournalUsecase = MockGetJournalUsecase();
    mockEditJournalUsecase = MockEditJournalUsecase();
    mockDeleteJournalUsecase = MockDeleteJournalUsecase();
    mockSearchJournalUsecase = MockSearchJournalUsecase();
    getAllJournalBloc = GetAllJournalBloc(
        getJournalUsecase: mockGetJournalUsecase,
        searchJournalUsecase: mockSearchJournalUsecase);
    journalBloc = JournalBloc(
        addJournalUsecase: mockAddJournalUsecase,
        editJournalUsecase: mockEditJournalUsecase,
        deleteJournalUsecase: mockDeleteJournalUsecase);
  });

  test('initial state is Loading', () {
    expect(getAllJournalBloc.state, isA<GetAllJournalInitial>());
  });
  blocTest(
    'emits Loaded when data is successfully fetched',
    build: () {
      when(mockGetJournalUsecase(any))
          .thenAnswer((realInvocation) async => Right(journals));
      return getAllJournalBloc;
    },
    act: (bloc) => bloc.add(GetAllJournalEventImp()),
    expect: () => [
      isA<GetAllJournalLoadingState>(),
      isA<GetAllJournalSuccessState>(),
    ],
  );
  blocTest(
    'emits Failed when data is not successfully fetched',
    build: () {
      when(mockGetJournalUsecase(any))
          .thenAnswer((realInvocation) async => Left(failure));
      return getAllJournalBloc;
    },
    act: (bloc) => bloc.add(GetAllJournalEventImp()),
    expect: () => [
      isA<GetAllJournalLoadingState>(),
      isA<GetAllJournalFailedState>(),
    ],
  );

  //////////search journal bloc
  blocTest(
    'emits success when data is successfully fetched',
    build: () {
      when(mockSearchJournalUsecase(any))
          .thenAnswer((realInvocation) async => Right(journals));
      return getAllJournalBloc;
    },
    act: (bloc) => bloc.add(GetSearchedEventImp(query: '')),
    expect: () => [
      isA<GetAllJournalLoadingState>(),
      isA<GetAllJournalSuccessState>(),
    ],
  );
  blocTest(
    'emits Failed when data is not successfully fetched',
    build: () {
      when(mockSearchJournalUsecase(any))
          .thenAnswer((realInvocation) async => Left(failure));
      return getAllJournalBloc;
    },
    act: (bloc) => bloc.add(GetSearchedEventImp(query: '')),
    expect: () => [
      isA<GetAllJournalLoadingState>(),
      isA<GetAllJournalFailedState>(),
    ],
  );
  //add journal bloc
  blocTest(
    'emits success when data is successfully fetched',
    build: () {
      when(mockAddJournalUsecase(any))
          .thenAnswer((realInvocation) async => Right(journal));
      return journalBloc;
    },
    act: (bloc) => bloc.add(AddJournalEvent(
      title: '',
      content: '',
    )),
    expect: () => [
      isA<AddJournalLoadingState>(),
      isA<AddJournalSuccessState>(),
    ],
  );
  blocTest(
    'emits failure when data is not successfully fetched',
    build: () {
      when(mockAddJournalUsecase(any))
          .thenAnswer((realInvocation) async => Left(failure));
      return journalBloc;
    },
    act: (bloc) => bloc.add(AddJournalEvent(
      title: '',
      content: '',
    )),
    expect: () => [
      isA<AddJournalLoadingState>(),
      isA<AddJournalFailedState>(),
    ],
  );

  //edit journal bloc
  blocTest(
    'emits success when data is successfully fetched',
    build: () {
      when(mockEditJournalUsecase(any))
          .thenAnswer((realInvocation) async => Right(journal));
      return journalBloc;
    },
    act: (bloc) => bloc.add(EditJournalEvent(
      id: '',
      title: '',
      content: '',
    )),
    expect: () => [
      isA<EditJournalLoadingState>(),
      isA<EditJournalSuccessState>(),
    ],
  );
  blocTest(
    'emits failure when data is not successfully fetched',
    build: () {
      when(mockEditJournalUsecase(any))
          .thenAnswer((realInvocation) async => Left(failure));
      return journalBloc;
    },
    act: (bloc) => bloc.add(EditJournalEvent(
      id: '',
      title: '',
      content: '',
    )),
    expect: () => [
      isA<EditJournalLoadingState>(),
      isA<EditJournalFailedState>(),
    ],
  );
  //delete journal bloc
  blocTest(
    'emits success when data is successfully fetched',
    build: () {
      when(mockDeleteJournalUsecase(any))
          .thenAnswer((realInvocation) async => Right(null));
      return journalBloc;
    },
    act: (bloc) => bloc.add(DeleteJournalEvent(
      id: '',
    )),
    expect: () => [
      isA<DeleteJournalLoadingState>(),
      isA<DeleteJournalSuccessState>(),
    ],
  );
  blocTest(
    'emits failure when data is not successfully fetched',
    build: () {
      when(mockDeleteJournalUsecase(any))
          .thenAnswer((realInvocation) async => Left(failure));
      return journalBloc;
    },
    act: (bloc) => bloc.add(DeleteJournalEvent(
      id: '',
    )),
    expect: () => [
      isA<DeleteJournalLoadingState>(),
      isA<DeleteJournalFailedState>(),
    ],
  );
}
