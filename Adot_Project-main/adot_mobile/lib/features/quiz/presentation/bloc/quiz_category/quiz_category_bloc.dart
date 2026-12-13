import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_category_entity.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_category_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'quiz_category_event.dart';
part 'quiz_category_state.dart';

class QuizCategoryBloc extends Bloc<QuizCategoryEvent, QuizCategoryState> {
  GetQuizCategoryUsecase getQuizCategoryUsecase;

  QuizCategoryBloc(this.getQuizCategoryUsecase) : super(QuizCategoryInitial()) {
    on<GetQuizCategoryEvent>(_getQuizCategory);
  }

  void _getQuizCategory(
      GetQuizCategoryEvent event, Emitter<QuizCategoryState> emit) async {
    emit(QuizCategoryLoading());

    final response = await getQuizCategoryUsecase(NoParams());

    response.fold(
      (l) => emit(QuizCategoryError()),
      (r) => emit(QuizCategoryLoaded(r)),
    );
  }
}
