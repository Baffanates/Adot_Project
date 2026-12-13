import 'dart:async';

import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_timer_entity.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'contractions_event.dart';
part 'contractions_state.dart';

class ContractionsBloc extends Bloc<ContractionsEvent, ContractionsState> {
  Timer? _timer;
  Timer? totalTimer;
  SaveContractionTimerUseCase saveContractionTimerUseCase;

  ContractionsBloc(this.saveContractionTimerUseCase)
      : super(ContractionsInitial()) {
    on<InitalizeContractionsEvent>(_initalizeContractions);
    on<StartContractionsTimerEvent>(_startContractionsTimer);
  }

  void _initalizeContractions(
      InitalizeContractionsEvent event, Emitter<ContractionsState> emit) {
    emit(ContractionsLoaded(globalTimer: 600, recordedTimers: []));
  }

  Future<void> _startContractionsTimer(
      StartContractionsTimerEvent event, Emitter<ContractionsState> emit) {
    // Create a Completer to track the completion of the asynchronous work.
    final Completer<void> completer = Completer<void>();

    totalTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      emit((state as ContractionsLoaded).copyWith());
    });

    _timer = Timer(const Duration(seconds: 600), () async {
      ContractionsLoaded st = state as ContractionsLoaded;

      final response = await saveContractionTimerUseCase(
        ContractionTimerParams(contractionTimers: st.recordedTimers),
      );

      response.fold(
        (l) => {},
        (r) => {emit(ContractionsSaved())},
      );
      totalTimer?.cancel();
      emit(ContractionsLoaded(globalTimer: 600, recordedTimers: []));
      completer.complete();
    });

    // Wait for the completer to complete before allowing the event handler to complete.
    return completer.future;
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    totalTimer?.cancel();
    return super.close();
  }
}
