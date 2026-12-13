import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/add_kick_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'kick_counter_event.dart';
part 'kick_counter_state.dart';

class KickCounterBloc extends Bloc<KickCounterEvent, KickCounterState> {
  final AddKickUsecase addKickUsecase;
  KickCounterBloc({required this.addKickUsecase})
      : super(KickCounterInitial()) {
    on<KickCounterAddedEvent>(onKickCounterAdded);
  }
  void onKickCounterAdded(
      KickCounterAddedEvent event, Emitter<KickCounterState> emit) async {
    emit(KickCounterLoadingstate());
    Either<Failure, KickEntity> response =
        await addKickUsecase(AddKickParam(kickCount: event.kickCount));
    KickCounterState state = response.fold((l) => KickCounterErrorState(),
        (kickEntity) => KickCounterSuccessState(kickEntities: kickEntity));
    emit(state);
  }
}
