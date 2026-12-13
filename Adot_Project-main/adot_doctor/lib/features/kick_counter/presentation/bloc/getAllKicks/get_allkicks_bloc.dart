import 'package:adot_doctor/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_doctor/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_allkicks_event.dart';
part 'get_allkicks_state.dart';

class GetAllkicksBloc extends Bloc<GetAllkicksEvent, GetAllkicksState> {
  final GetKickListUsecase getKickListUsecase;
  GetAllkicksBloc({required this.getKickListUsecase})
      : super(GetAllkicksInitial()) {
    on<GetAllKicksListEvent>(getAllKicksListEvent);
  }

  void getAllKicksListEvent(
      GetAllKicksListEvent event, Emitter<GetAllkicksState> emit) async {
    emit(GetAllkicksLoadingState());
    final result = await getKickListUsecase(event.getKickListParam);
    GetAllkicksState state = result.fold((l) => GetAllkicksErrorState(),
        (kicks) => GetAllkicksSuccessState(kicks: kicks));

    emit(state);
  }
}
