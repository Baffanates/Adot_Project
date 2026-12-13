import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_category_entity.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_category_usecase.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz_category/quiz_category_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'quiz_category_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetQuizCategoryUsecase>()])
void main() {
  late QuizCategoryBloc quizCategoryBloc;
  late MockGetQuizCategoryUsecase mockGetQuizCategoryUsecase;

  setUp(() {
    mockGetQuizCategoryUsecase = MockGetQuizCategoryUsecase();
    quizCategoryBloc = QuizCategoryBloc(mockGetQuizCategoryUsecase);
  });

  tearDown(() {
    quizCategoryBloc.close();
  });

  group('QuizCategoryBloc', () {
    final mockCategory = QuizCategoryEntity(id: 'id', title: 'name');

    // initial test
    test('initial state is QuizCategoryInitial', () {
      expect(quizCategoryBloc.state, isA<QuizCategoryInitial>());
    });

    blocTest<QuizCategoryBloc, QuizCategoryState>(
      'emits [QuizCategoryLoading, QuizCategoryLoaded] when GetQuizCategoryEvent is added',
      build: () {
        when(mockGetQuizCategoryUsecase(any))
            .thenAnswer((_) async => Right(mockCategory));
        return quizCategoryBloc;
      },
      act: (bloc) => bloc.add(GetQuizCategoryEvent()),
      expect: () => [isA<QuizCategoryLoading>(), isA<QuizCategoryLoaded>()],
    );

    blocTest<QuizCategoryBloc, QuizCategoryState>(
      'emits [QuizCategoryLoading, QuizCategoryError] when GetQuizCategoryEvent is added and usecase fails',
      build: () {
        when(mockGetQuizCategoryUsecase(NoParams()))
            .thenAnswer((_) async => Left(ServerFailure()));
        return quizCategoryBloc;
      },
      act: (bloc) => bloc.add(GetQuizCategoryEvent()),
      expect: () => [isA<QuizCategoryLoading>(), isA<QuizCategoryError>()],
    );
  });
}
