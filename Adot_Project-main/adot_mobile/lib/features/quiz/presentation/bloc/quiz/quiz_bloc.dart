import 'package:adot_mobile/features/quiz/domain/entity/quiz_entity.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  GetQuizUsecase getQuizUsecase;
  QuizBloc({required this.getQuizUsecase}) : super(QuizInitial()) {
    on<GetQuizEvent>(_onGetQuiz);
  }

  void _onGetQuiz(GetQuizEvent event, Emitter<QuizState> emit) async {
    emit(QuizLoading());

    final response = await getQuizUsecase(event.params);

    response.fold(
      (l) => emit(QuizLoadingFailed()),
      (r) => emit(QuizLoaded(quiz: r)),
    );
  }
}
