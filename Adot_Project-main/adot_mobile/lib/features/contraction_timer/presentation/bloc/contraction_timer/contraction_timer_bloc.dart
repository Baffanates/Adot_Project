import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_timer_entity.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'contraction_timer_event.dart';
part 'contraction_timer_state.dart';

class ContractionTimerBloc
    extends Bloc<ContractionTimerEvent, ContractionTimerState> {
  SaveContractionTimerUseCase saveContractionTimerUseCase;
  ContractionTimerBloc(this.saveContractionTimerUseCase)
      : super(ContractionTimerInitial()) {
    on<SaveContractionTimerEvent>(onContractionSaved);
  }
  void onContractionSaved(SaveContractionTimerEvent event,
      Emitter<ContractionTimerState> emit) async {
    emit(ContractionTimerSaving());

    final response = await saveContractionTimerUseCase(
      ContractionTimerParams(contractionTimers: event.contractionTimers),
    );

    response.fold(
      (l) => emit(ContractionTimerSavingFailed()),
      (r) => emit(ContractionTimerSaved()),
    );
  }
}
