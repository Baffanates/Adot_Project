import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_entity.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz/quiz_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'quiz_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetQuizUsecase>()])
void main() {
  late QuizBloc quizBloc;
  late MockGetQuizUsecase mockGetQuizUsecase;

  setUp(() {
    mockGetQuizUsecase = MockGetQuizUsecase();
    quizBloc = QuizBloc(getQuizUsecase: mockGetQuizUsecase);
  });

  tearDown(() {
    quizBloc.close();
  });

  group('QuizBloc', () {
    final params = QuizParams(topicId: 'topicId');
    const tQuizEntity = QuizEntity(questions: []);

    // initial test
    test('initial state is QuizInitial', () {
      expect(quizBloc.state, isA<QuizInitial>());
    });

    blocTest<QuizBloc, QuizState>(
      'emits [QuizLoading, QuizLoaded] when GetQuizEvent is added',
      build: () {
        when(mockGetQuizUsecase(any))
            .thenAnswer((_) async => Right(tQuizEntity));
        return quizBloc;
      },
      act: (bloc) => bloc.add(GetQuizEvent(params: params)),
      expect: () => [isA<QuizLoading>(), isA<QuizLoaded>()],
    );

    blocTest<QuizBloc, QuizState>(
      'emits [QuizLoading, QuizLoadingFailed] when GetQuizEvent is added and usecase fails',
      build: () {
        when(mockGetQuizUsecase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return quizBloc;
      },
      act: (bloc) => bloc.add(GetQuizEvent(params: params)),
      expect: () => [isA<QuizLoading>(), isA<QuizLoadingFailed>()],
    );
  });
}
