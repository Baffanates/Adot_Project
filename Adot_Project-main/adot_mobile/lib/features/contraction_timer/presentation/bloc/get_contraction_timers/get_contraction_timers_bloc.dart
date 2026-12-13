import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_session_entity.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_contraction_timers_event.dart';
part 'get_contraction_timers_state.dart';

class GetContractionTimersBloc
    extends Bloc<GetContractionTimersEvent, GetContractionTimersState> {
  GetContractionTimersUseCase getContractionTimersUseCase;

  GetContractionTimersBloc(this.getContractionTimersUseCase)
      : super(GetContractionTimersInitial()) {
    on<GetContractionTimersEvent>(_onGetContraction);
  }

  void _onGetContraction(GetContractionTimersEvent event,
      Emitter<GetContractionTimersState> emit) async {
    emit(GetContractionTimersLoading());

    final response = await getContractionTimersUseCase(NoParams());

    response.fold(
      (l) => emit(GetContractionTimersLoadingFailed()),
      (r) => emit(GetContractionTimersLoaded(contractionSessions: r)),
    );
  }
}
