import 'dart:async';

import 'package:adot_mobile/features/vitals/domain/entities/bp_graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_Bp_graph_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_bp_graph_event.dart';
part 'get_bp_graph_state.dart';

class GetBpGraphBloc extends Bloc<GetBpGraphEvent, GetBpGraphState> {
  final GetBpGraphUsecase getBp;
  GetBpGraphBloc({required this.getBp}) : super(GetBpGraphInitial()) {
    on<GetBpGraphEventImp>(getBpGraphEventImp);
  }

  FutureOr<void> getBpGraphEventImp(
      GetBpGraphEventImp event, Emitter<GetBpGraphState> emit) async {
    emit(GetBpGraphLoadingState());
    final result =
        await getBp(GetBpGraphParam(month: event.month, year: event.year));
    result.fold((l) => emit(GetBpGraphFailedState()),
        (r) => emit(GetBpGraphSuccessState(points: r)));
  }
}
